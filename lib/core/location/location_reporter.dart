import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import '../data/rider_repository.dart';
import '../i18n/l10n.dart';

/// Whether the app can read the rider's location right now.
enum LocationAccess { unknown, granted, denied, deniedForever, serviceOff }

/// What the position stream is for. [idle]: online, waiting for jobs — a
/// low-power stream whose only job is keeping the app alive in the
/// background (Android foreground service / iOS background location) so the
/// heartbeat keeps the rider dispatchable. [tracking]: carrying jobs —
/// positions go to the customers' tracking maps.
enum LocationMode { off, idle, tracking }

/// Sends the rider's position for the customer's tracking map while a job is
/// in progress — and only then. One position stream (distance filter + a
/// minimum interval between sends), which keeps running in the background:
/// on Android through geolocator's location foreground service (with an
/// ongoing notification), on iOS through the `location` background mode
/// with the blue indicator.
///
/// While the rider is online with no job, the same machinery runs in a
/// low-power [LocationMode.idle] (nothing is sent) so the app isn't frozen
/// and its heartbeat keeps going with the screen off. Everything stops when
/// the rider is offline with no job.
class LocationReporter {
  LocationReporter(this._repository) {
    _instance = this;
  }

  final RiderRepository _repository;

  /// Don't send more often than this, however fast the rider moves.
  static const minInterval = Duration(seconds: 10);

  /// Metres the rider must move before the OS reports a new position.
  static const distanceFilter = 25;

  /// Kept for callers of the old timer-based API.
  static const interval = minInterval;

  /// Location permission / service state for banners. Updated whenever
  /// tracking starts and by [refreshStatus]; never prompts by itself.
  static final status = LocationAccess.unknown.obs;

  static LocationReporter? _instance;

  /// The OS prompt is shown at most once automatically per app session;
  /// after that only a rider tap ([requestAccess]) asks again.
  static bool _prompted = false;
  static StreamSubscription<ServiceStatus>? _serviceSub;

  StreamSubscription<Position>? _sub;
  bool _starting = false;
  List<int> _jobIds = const [];
  bool _online = false;

  /// The mode the running stream was started with.
  LocationMode _running = LocationMode.off;

  /// The mode the rider's state calls for.
  LocationMode get desiredMode => _jobIds.isNotEmpty
      ? LocationMode.tracking
      : _online
          ? LocationMode.idle
          : LocationMode.off;

  LocationMode get runningMode => _sub == null ? LocationMode.off : _running;

  /// Low-power settings while waiting for jobs.
  static const idleDistanceFilter = 100;
  static const idleInterval = Duration(seconds: 60);

  Position? _latest;

  /// The newest position from the stream (idle or tracking), for the
  /// heartbeat — so ops see where an idle rider is (dispatch map).
  Position? get latest => _latest;
  DateTime? _lastSent;
  Timer? _flush;
  bool _sending = false;

  bool get isRunning => _sub != null || _starting;
  List<int> get jobIds => _jobIds;

  /// Tracks while [jobIds] is non-empty, keeps a low-power stream while
  /// [online] with no job, and stops otherwise. Safe to call on every poll:
  /// a running stream is reused, never doubled.
  ///
  /// Switching between idle and tracking restarts the stream with new
  /// settings — but only while the app is in the foreground: Android won't
  /// let a backgrounded app start a foreground service, so in the background
  /// the running stream is kept (positions still go to any jobs) and
  /// [reconcile] switches it when the app is back.
  Future<void> track(List<int> jobIds, {bool? online}) async {
    _jobIds = List.unmodifiable(jobIds);
    if (online != null) _online = online;
    final desired = desiredMode;
    if (desired == LocationMode.off) {
      _stopStream();
      return;
    }
    if (_sub != null && _running != desired) {
      if (!_inForeground) return;
      _stopStream();
    }
    // Guard set before the first await, so overlapping polls can't each
    // start a stream.
    if (_sub != null || _starting) return;
    _starting = true;
    try {
      _watchService();
      if (!await _ensurePermission()) return;
      // Jobs may have finished (or the rider signed out) while we waited.
      final mode = desiredMode;
      if (mode == LocationMode.off || _sub != null) return;
      _running = mode;
      _sub = Geolocator.getPositionStream(locationSettings: _settings(mode))
          .listen(_onPosition, onError: _onStreamError, cancelOnError: true);
    } catch (error) {
      debugPrint('location tracking not started: $error');
    } finally {
      _starting = false;
    }
  }

  /// Back in the foreground: bring the stream in line with [desiredMode].
  Future<void> reconcile() => track(_jobIds);

  bool get _inForeground {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == null || state == AppLifecycleState.resumed;
  }

  /// Stops the stream (and with it the foreground service / background
  /// updates) and forgets the jobs and the online flag.
  void stop() {
    _jobIds = const [];
    _online = false;
    _stopStream();
  }

  void _stopStream() {
    _sub?.cancel();
    _sub = null;
    _running = LocationMode.off;
    _flush?.cancel();
    _flush = null;
    _latest = null;
    _lastSent = null;
  }

  // ---------------------------------------------------------------------------
  // Permission & service status (static: one location state per device).

  /// Re-reads service + permission without prompting. Resumes tracking when
  /// access came back (e.g. the rider returned from Settings).
  static Future<LocationAccess> refreshStatus() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        status.value = LocationAccess.serviceOff;
      } else {
        status.value = _map(await Geolocator.checkPermission());
      }
    } catch (_) {
      status.value = LocationAccess.unknown;
    }
    if (status.value == LocationAccess.granted) _instance?._resume();
    return status.value;
  }

  /// Shows the OS permission prompt. Call from a rider tap (the banner's
  /// "Allow"); when the OS won't prompt any more the result is
  /// [LocationAccess.deniedForever] and [openSettings] is the way out.
  static Future<LocationAccess> requestAccess() async {
    _prompted = true;
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        status.value = LocationAccess.serviceOff;
      } else {
        status.value = _map(await Geolocator.requestPermission());
      }
    } catch (_) {
      status.value = LocationAccess.unknown;
    }
    if (status.value == LocationAccess.granted) _instance?._resume();
    return status.value;
  }

  /// Opens the system screen that fixes the current [status].
  static Future<bool> openSettings() async {
    try {
      return status.value == LocationAccess.serviceOff
          ? await Geolocator.openLocationSettings()
          : await Geolocator.openAppSettings();
    } catch (_) {
      return false;
    }
  }

  static LocationAccess _map(LocationPermission permission) =>
      switch (permission) {
        LocationPermission.always ||
        LocationPermission.whileInUse =>
          LocationAccess.granted,
        LocationPermission.deniedForever => LocationAccess.deniedForever,
        LocationPermission.denied ||
        LocationPermission.unableToDetermine =>
          LocationAccess.denied,
      };

  static void _watchService() {
    if (_serviceSub != null) return;
    try {
      _serviceSub = Geolocator.getServiceStatusStream().listen(
        (_) => refreshStatus(),
        onError: (_) {},
      );
    } catch (_) {
      // Not supported on this platform; status still updates on each track.
    }
  }

  Future<bool> _ensurePermission() async {
    var access = await refreshStatus();
    if (access == LocationAccess.denied && !_prompted) {
      access = await requestAccess();
    }
    return access == LocationAccess.granted;
  }

  void _resume() {
    if (desiredMode != LocationMode.off && _sub == null && !_starting) {
      track(_jobIds);
    }
  }

  // ---------------------------------------------------------------------------
  // Stream.

  LocationSettings _settings(LocationMode mode) {
    final idle = mode == LocationMode.idle;
    if (Platform.isAndroid) {
      final strings = l10n;
      return AndroidSettings(
        accuracy: idle ? LocationAccuracy.medium : LocationAccuracy.high,
        distanceFilter: idle ? idleDistanceFilter : distanceFilter,
        intervalDuration: idle ? idleInterval : minInterval,
        foregroundNotificationConfig: ForegroundNotificationConfig(
          notificationTitle:
              idle ? strings.onlineServiceTitle : strings.locTrackingTitle,
          notificationText:
              idle ? strings.onlineServiceText : strings.locTrackingText,
          notificationChannelName:
              idle ? strings.onlineServiceChannel : strings.locTrackingChannel,
          setOngoing: true,
          enableWakeLock: true,
        ),
      );
    }
    if (Platform.isIOS) {
      return AppleSettings(
        accuracy: idle ? LocationAccuracy.low : LocationAccuracy.high,
        distanceFilter: idle ? idleDistanceFilter : distanceFilter,
        activityType: idle
            ? ActivityType.otherNavigation
            : ActivityType.automotiveNavigation,
        pauseLocationUpdatesAutomatically: false,
        allowBackgroundLocationUpdates: true,
        showBackgroundLocationIndicator: true,
      );
    }
    return LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: idle ? idleDistanceFilter : distanceFilter);
  }

  void _onPosition(Position position) {
    _latest = position;
    final last = _lastSent;
    final now = DateTime.now();
    if (last == null || now.difference(last) >= minInterval) {
      _send();
    } else {
      _flush ??= Timer(minInterval - now.difference(last), () {
        _flush = null;
        _send();
      });
    }
  }

  void _onStreamError(Object error) {
    debugPrint('location stream stopped: $error');
    _sub = null;
    _running = LocationMode.off;
    // Service switched off / permission revoked mid-job: reflect it in the
    // banner; the next poll (or refreshStatus) restarts the stream.
    refreshStatus();
  }

  Future<void> _send() async {
    final position = _latest;
    if (position == null || _sending || _jobIds.isEmpty) return;
    _sending = true;
    _lastSent = DateTime.now();
    try {
      for (final id in _jobIds) {
        await _repository.reportLocation(
            id, position.latitude, position.longitude,
            heading: position.heading);
      }
    } catch (error) {
      // A missed ping is fine — the next one is seconds away.
      debugPrint('location ping skipped: $error');
    } finally {
      _sending = false;
    }
  }
}
