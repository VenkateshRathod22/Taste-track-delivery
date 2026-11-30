import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';

import '../location/location_reporter.dart';

/// Something the phone must allow for the rider to get (and hear) jobs.
enum ReadinessItem {
  notifications,

  /// Android: the `rider_jobs` channel itself (it can be muted or blocked
  /// while notifications in general are allowed).
  jobAlerts,

  /// Android 14+: offers may open full screen on a locked phone.
  fullScreen,
  location,
  backgroundLocation,
  battery,
}

/// Where one item stands. [blocked] means the OS won't ask again: only the
/// settings screen can fix it.
enum ReadinessState { ok, missing, blocked, serviceOff }

class ReadinessCheck {
  const ReadinessCheck(this.item, this.state,
      {required this.critical, this.strong = false});

  final ReadinessItem item;
  final ReadinessState state;

  /// Going online is blocked until a critical item is ok; the others are
  /// recommended (the rider may go online anyway).
  final bool critical;

  /// Recommended, but missing it costs jobs (silent offers, a killed app):
  /// the checklist comes back every time the rider goes online without it.
  final bool strong;

  bool get ok => state == ReadinessState.ok;
}

/// Notification permission as the readiness check sees it.
enum NotificationAccess { granted, notDetermined, denied }

/// The phone's readiness to go online. Built by [DeviceReadiness.check]; the
/// rules live in [ReadinessReport.evaluate] so they can be tested without a
/// device.
class ReadinessReport {
  const ReadinessReport(this.checks);

  final List<ReadinessCheck> checks;

  static const ready = ReadinessReport([]);

  /// Every critical item is ok.
  bool get canGoOnline => checks.every((c) => !c.critical || c.ok);

  bool get allOk => checks.every((c) => c.ok);

  /// A strongly recommended item is missing (see [ReadinessCheck.strong]).
  bool get strongMissing => checks.any((c) => !c.ok && c.strong);

  /// Items still needing attention, critical first.
  List<ReadinessCheck> get problems => [
        ...checks.where((c) => !c.ok && c.critical),
        ...checks.where((c) => !c.ok && !c.critical),
      ];

  ReadinessCheck? operator [](ReadinessItem item) {
    for (final check in checks) {
      if (check.item == item) return check;
    }
    return null;
  }

  /// * Notifications and location are critical: without them the rider
  ///   misses every job push / gets no jobs in their area.
  /// * Android: battery-optimisation exemption is recommended so the online
  ///   foreground service and heartbeat survive Doze. Null = can't tell.
  /// * iOS: "Always" location is recommended so the rider stays online
  ///   while locked even if the OS relaunches the app. Null = not asked.
  /// * Android: the job-alert channel ([jobsChannel] `ok` / `muted` /
  ///   `blocked`): blocked is critical (offers never alert), muted strongly
  ///   recommended. Only checked once notifications are allowed.
  /// * Android 14+: full-screen offers ([fullScreenAllowed]) strongly
  ///   recommended; battery exemption too.
  static ReadinessReport evaluate({
    required NotificationAccess notifications,
    required bool notificationsCanPrompt,
    required LocationAccess location,
    required bool isAndroid,
    bool? alwaysLocation,
    bool? batteryExempt,
    String? jobsChannel,
    bool? fullScreenAllowed,
  }) {
    final notificationsOk = notifications == NotificationAccess.granted;
    final checks = <ReadinessCheck>[
      ReadinessCheck(
        ReadinessItem.notifications,
        switch (notifications) {
          NotificationAccess.granted => ReadinessState.ok,
          NotificationAccess.notDetermined => ReadinessState.missing,
          NotificationAccess.denied => notificationsCanPrompt
              ? ReadinessState.missing
              : ReadinessState.blocked,
        },
        critical: true,
      ),
      if (isAndroid &&
          notificationsOk &&
          (jobsChannel == 'muted' || jobsChannel == 'blocked' ||
              jobsChannel == 'ok'))
        ReadinessCheck(
          ReadinessItem.jobAlerts,
          switch (jobsChannel) {
            'ok' => ReadinessState.ok,
            'blocked' => ReadinessState.blocked,
            _ => ReadinessState.missing,
          },
          critical: jobsChannel == 'blocked',
          strong: true,
        ),
      if (isAndroid && notificationsOk && fullScreenAllowed != null)
        ReadinessCheck(
          ReadinessItem.fullScreen,
          fullScreenAllowed ? ReadinessState.ok : ReadinessState.blocked,
          critical: false,
          strong: true,
        ),
      ReadinessCheck(
        ReadinessItem.location,
        switch (location) {
          LocationAccess.granted => ReadinessState.ok,
          LocationAccess.serviceOff => ReadinessState.serviceOff,
          LocationAccess.deniedForever => ReadinessState.blocked,
          LocationAccess.denied ||
          LocationAccess.unknown =>
            ReadinessState.missing,
        },
        critical: true,
      ),
      if (isAndroid && batteryExempt != null)
        ReadinessCheck(
          ReadinessItem.battery,
          batteryExempt ? ReadinessState.ok : ReadinessState.missing,
          critical: false,
          strong: true,
        ),
      if (!isAndroid &&
          alwaysLocation != null &&
          location == LocationAccess.granted)
        ReadinessCheck(
          ReadinessItem.backgroundLocation,
          alwaysLocation ? ReadinessState.ok : ReadinessState.missing,
          critical: false,
        ),
    ];
    return ReadinessReport(checks);
  }
}

/// Reads and fixes the phone settings in [ReadinessReport]. Never prompts on
/// its own: [fix] is called from a rider tap.
class DeviceReadiness {
  DeviceReadiness({FirebaseMessaging? messaging}) : _messaging = messaging;

  static const _channel = MethodChannel('rapidmart/rider_device');

  final FirebaseMessaging? _messaging;
  FirebaseMessaging get _fcm => _messaging ?? FirebaseMessaging.instance;

  /// Android 13+ re-prompts for notifications a couple of times; iOS asks once.
  bool _notificationsPrompted = false;

  Future<ReadinessReport> check() async {
    final notifications = await _notificationAccess();
    final location = await LocationReporter.refreshStatus();
    bool? always;
    bool? battery;
    if (Platform.isIOS && location == LocationAccess.granted) {
      try {
        always =
            await Geolocator.checkPermission() == LocationPermission.always;
      } catch (_) {}
    }
    String? jobsChannel;
    bool? fullScreen;
    if (Platform.isAndroid) {
      battery = await _batteryExempt();
      jobsChannel = await _invoke<String>('jobsChannelStatus');
      fullScreen = await _invoke<bool>('canUseFullScreenIntent');
    }
    return ReadinessReport.evaluate(
      notifications: notifications,
      notificationsCanPrompt: Platform.isAndroid && !_notificationsPrompted,
      location: location,
      isAndroid: Platform.isAndroid,
      alwaysLocation: always,
      batteryExempt: battery,
      jobsChannel: jobsChannel,
      fullScreenAllowed: fullScreen,
    );
  }

  /// Whether the battery exemption is still missing (Android; false when
  /// it can't tell) — for the dashboard's reminder while online.
  Future<bool> batteryAtRisk() async {
    if (!Platform.isAndroid) return false;
    return await _batteryExempt() == false;
  }

  Future<T?> _invoke<T>(String method) async {
    try {
      return await _channel.invokeMethod<T>(method);
    } catch (_) {
      return null;
    }
  }

  /// Does the one thing that fixes [check]: the OS prompt when it will still
  /// show, else the matching settings screen.
  Future<void> fix(ReadinessCheck check) async {
    try {
      switch (check.item) {
        case ReadinessItem.notifications:
          if (check.state == ReadinessState.missing) {
            _notificationsPrompted = true;
            final settings = await _fcm.requestPermission(
                alert: true, badge: true, sound: true);
            if (settings.authorizationStatus == AuthorizationStatus.denied) {
              await _openNotificationSettings();
            }
          } else {
            await _openNotificationSettings();
          }
        case ReadinessItem.location:
          if (check.state == ReadinessState.missing) {
            final access = await LocationReporter.requestAccess();
            if (access == LocationAccess.deniedForever) {
              await LocationReporter.openSettings();
            }
          } else {
            await LocationReporter.openSettings();
          }
        case ReadinessItem.backgroundLocation:
          // iOS shows the "Change to Always Allow" prompt once; after that
          // only Settings can change it.
          final permission = await Geolocator.requestPermission();
          if (permission != LocationPermission.always) {
            await Geolocator.openAppSettings();
          }
        case ReadinessItem.battery:
          await _channel
              .invokeMethod<bool>('requestIgnoreBatteryOptimizations');
        case ReadinessItem.jobAlerts:
          await _channel.invokeMethod<bool>('openChannelSettings');
        case ReadinessItem.fullScreen:
          await _channel.invokeMethod<bool>('openFullScreenIntentSettings');
      }
    } catch (error) {
      debugPrint('readiness fix ${check.item}: $error');
    }
  }

  Future<NotificationAccess> _notificationAccess() async {
    try {
      final settings = await _fcm.getNotificationSettings();
      return switch (settings.authorizationStatus) {
        AuthorizationStatus.authorized ||
        AuthorizationStatus.provisional =>
          NotificationAccess.granted,
        AuthorizationStatus.notDetermined => NotificationAccess.notDetermined,
        AuthorizationStatus.denied => NotificationAccess.denied,
      };
    } catch (_) {
      // Can't tell (no Firebase): don't block the rider on it.
      return NotificationAccess.granted;
    }
  }

  Future<bool?> _batteryExempt() async {
    try {
      return await _channel
          .invokeMethod<bool>('isIgnoringBatteryOptimizations');
    } catch (_) {
      return null;
    }
  }

  Future<void> _openNotificationSettings() async {
    if (Platform.isAndroid) {
      try {
        if (await _channel.invokeMethod<bool>('openNotificationSettings') ==
            true) {
          return;
        }
      } catch (_) {}
    }
    await Geolocator.openAppSettings();
  }
}
