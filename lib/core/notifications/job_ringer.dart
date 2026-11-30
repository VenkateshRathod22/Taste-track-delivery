import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../i18n/l10n.dart';
import 'notification_ids.dart';

/// What [JobRinger] needs from the phone. [LocalRingBackend] is the real
/// one; tests swap in a fake.
abstract class RingBackend {
  /// Starts the ring. Returns true when the OS keeps repeating the sound by
  /// itself (Android's insistent notification) so no re-post is needed.
  /// [timeout]: the OS drops the notification by then even if this process
  /// is gone — a ring must never outlive the offer.
  Future<bool> ring(
      {required String title,
      String? body,
      required Duration timeout,
      String? payload});

  /// Re-posts the sound (iOS has no insistent flag).
  Future<void> repost({required String title});

  /// Removes the ring notification, whatever this process remembers.
  Future<void> cancel();

  /// One buzz.
  void buzz();
}

/// The ring as local notifications on [NotificationIds.ring].
class LocalRingBackend implements RingBackend {
  LocalRingBackend([FlutterLocalNotificationsPlugin? plugin])
      : _local = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _local;

  static const _jobsChannelId = 'rider_jobs';

  /// Android `Notification.FLAG_INSISTENT`.
  static const _flagInsistent = 4;

  @override
  Future<bool> ring(
      {required String title,
      String? body,
      required Duration timeout,
      String? payload}) async {
    if (Platform.isAndroid) {
      final strings = l10n;
      await _local.show(
        id: NotificationIds.ring,
        title: title,
        body: body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _jobsChannelId,
            strings.notifChannelJobs,
            channelDescription: strings.notifChannelJobsDesc,
            importance: Importance.max,
            priority: Priority.max,
            category: AndroidNotificationCategory.call,
            sound: const RawResourceAndroidNotificationSound('new_order'),
            // Ongoing while the offer is up, but the OS removes it at the
            // offer's end even if this process was killed mid-ring.
            ongoing: true,
            autoCancel: true,
            timeoutAfter: timeout.inMilliseconds,
            additionalFlags: Int32List.fromList([_flagInsistent]),
          ),
        ),
        payload: payload,
      );
      return true;
    }
    if (Platform.isIOS) await repost(title: title);
    return false;
  }

  @override
  Future<void> repost({required String title}) async {
    if (!Platform.isIOS) return;
    await _local.show(
      id: NotificationIds.ring,
      title: title,
      body: null,
      notificationDetails: const NotificationDetails(
        iOS: DarwinNotificationDetails(
          presentAlert: false,
          presentBanner: false,
          presentList: false,
          presentBadge: false,
          presentSound: true,
          sound: 'new_order.wav',
          // Rings through Focus modes (Driving); needs the
          // time-sensitive entitlement.
          interruptionLevel: InterruptionLevel.timeSensitive,
        ),
      ),
    );
  }

  @override
  Future<void> cancel() => _local.cancel(id: NotificationIds.ring);

  @override
  void buzz() => unawaited(HapticFeedback.heavyImpact());
}

/// Rings for an incoming job until the rider accepts, declines or the offer
/// runs out — like an incoming call. Started by the request screen when it
/// was opened by a new-job push; stopped when that screen closes, when the
/// job is taken by someone else, and at the latest after [maxRing] (or the
/// offer's own expiry, whichever is sooner).
///
/// Android: one "insistent" notification on the jobs channel (the OS repeats
/// its sound until it's cancelled) with `timeoutAfter`, so even a ring whose
/// process died (swiped away, OEM kill, crash) stops by itself. iOS has no
/// insistent flag, so a sound-only time-sensitive local notification is
/// re-posted every [repeat]. Both buzz. [cancelStale] runs at every start-up
/// and drops a ring left behind by an earlier process.
class JobRinger {
  JobRinger({RingBackend? backend, DateTime Function()? clock})
      : _backend = backend,
        _now = clock ?? DateTime.now;

  /// For tests that override start/stop.
  @visibleForTesting
  JobRinger.forTest() : this();

  static final JobRinger instance = JobRinger();

  /// The longest a ring lasts: the request screen's countdown.
  static const maxRing = Duration(seconds: 30);
  static const repeat = Duration(seconds: 4);

  RingBackend? _backend;
  RingBackend get backend => _backend ??= LocalRingBackend();
  final DateTime Function() _now;

  Timer? _repeat;
  Timer? _timeout;
  int? _jobId;

  bool get isRinging => _jobId != null;
  int? get jobId => _jobId;

  /// How long a ring for an offer expiring at [expiresAt] may last.
  @visibleForTesting
  Duration ringFor(DateTime? expiresAt) {
    if (expiresAt == null) return maxRing;
    final left = expiresAt.difference(_now());
    if (left <= Duration.zero) return Duration.zero;
    return left < maxRing ? left : maxRing;
  }

  /// Rings for [jobId]. Does nothing for an offer that has already expired.
  Future<void> start(int jobId,
      {String? title, String? body, DateTime? expiresAt, String? payload}) async {
    if (_jobId == jobId) return;
    await stop();
    final duration = ringFor(expiresAt);
    if (duration <= Duration.zero) return;
    _jobId = jobId;
    _timeout = Timer(duration, () => stop(jobId: jobId));
    final ringTitle = title ?? _safeTitle();
    var repeats = false;
    try {
      repeats = await backend.ring(
          title: ringTitle, body: body, timeout: duration, payload: payload);
    } catch (error) {
      debugPrint('job ringer: $error');
    }
    // Stopped while the notification was being posted.
    if (_jobId != jobId) {
      await _cancelQuietly();
      return;
    }
    backend.buzz();
    _repeat = Timer.periodic(repeat, (_) {
      backend.buzz();
      if (!repeats) {
        backend.repost(title: ringTitle).catchError((Object _) {});
      }
    });
  }

  /// Stops the ring. With [jobId], only if it's that job's ring (a late
  /// "taken" for another job must not silence this one). The notification
  /// is always cancelled — never only when this process remembers ringing.
  Future<void> stop({int? jobId}) async {
    if (jobId != null && _jobId != null && _jobId != jobId) return;
    _repeat?.cancel();
    _repeat = null;
    _timeout?.cancel();
    _timeout = null;
    _jobId = null;
    await _cancelQuietly();
  }

  /// At start-up: a ring an earlier process left behind (it was killed
  /// mid-ring) is dropped even though this process never started it.
  Future<void> cancelStale() async {
    if (_jobId != null) return;
    await _cancelQuietly();
  }

  Future<void> _cancelQuietly() async {
    try {
      await backend.cancel();
    } catch (_) {}
  }

  String _safeTitle() {
    try {
      return l10n.requestTitle;
    } catch (_) {
      return '';
    }
  }
}
