import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/generated/app_localizations.dart';
import 'notification_ids.dart';

/// A job offer that reached the phone while the app was in the background:
/// enough to reopen it as a ringing request screen when the rider comes back
/// (if it's still live). Written by the background isolate, read by the app.
class StoredOffer {
  const StoredOffer(
      {required this.data, required this.receivedAt, this.expiresAt});

  /// The push data (strings), as PendingPush.fromData reads it.
  final Map<String, String> data;
  final DateTime receivedAt;
  final DateTime? expiresAt;

  int? get jobKey {
    final parcel = int.tryParse(data['parcel_id'] ?? '');
    return int.tryParse(data['order_id'] ?? '') ??
        (parcel != null ? -parcel : null);
  }

  /// Still worth showing at [now]: before its expiry, or (no expiry) within
  /// [OfferAlerts.defaultRing] of arriving.
  bool isLive(DateTime now) {
    final until = expiresAt ?? receivedAt.add(OfferAlerts.defaultRing);
    return until.isAfter(now);
  }

  Map<String, dynamic> toJson() => {
        'data': data,
        'received_at': receivedAt.toUtc().toIso8601String(),
        if (expiresAt != null) 'expires_at': expiresAt!.toUtc().toIso8601String(),
      };

  static StoredOffer? fromJson(Object? json) {
    if (json is! Map) return null;
    final data = json['data'];
    final received = DateTime.tryParse(json['received_at']?.toString() ?? '');
    if (data is! Map || received == null) return null;
    return StoredOffer(
      data: data.map((k, v) => MapEntry(k.toString(), v.toString())),
      receivedAt: received,
      expiresAt: DateTime.tryParse(json['expires_at']?.toString() ?? ''),
    );
  }
}

/// The offer notification for a rider who isn't looking at the app (Android):
/// rings over and over like an incoming call (insistent, `category: call`),
/// opens the request screen full screen on a locked phone (full-screen
/// intent), has Accept / Decline buttons that open the app to the request,
/// and disappears by itself when the offer expires (`timeoutAfter`).
///
/// iOS can't do this from the background; there the server's time-sensitive
/// APNs alert with the job sound is the offer.
class OfferAlerts {
  OfferAlerts([FlutterLocalNotificationsPlugin? plugin]) : _plugin = plugin;

  /// Swapped in tests.
  static OfferAlerts instance = OfferAlerts();

  FlutterLocalNotificationsPlugin? _plugin;
  FlutterLocalNotificationsPlugin get _local =>
      _plugin ??= FlutterLocalNotificationsPlugin();

  /// Accept / Decline buttons (`NotificationResponse.actionId`).
  static const actionAccept = 'offer_accept';
  static const actionDecline = 'offer_decline';

  /// How long an offer rings without a server expiry (the request screen's
  /// countdown).
  static const defaultRing = Duration(seconds: 30);

  /// Payload marker: MainActivity shows the app over the lock screen only
  /// for launches from an offer.
  static const lockScreenFlag = 'lock';

  static const _jobsChannelId = 'rider_jobs';
  static const _storeKey = 'rider.background_offer';

  /// Android `Notification.FLAG_INSISTENT`.
  static const _flagInsistent = 4;

  /// How long the alert may ring for an offer expiring at [expiresAt].
  static Duration ringFor(DateTime? expiresAt, DateTime now) {
    if (expiresAt == null) return defaultRing;
    final left = expiresAt.difference(now);
    if (left <= Duration.zero) return Duration.zero;
    return left;
  }

  /// Posts the ringing offer for [jobKey]. Does nothing for an offer already
  /// past [expiresAt] or off Android.
  Future<bool> show({
    required int jobKey,
    required String payload,
    required AppLocalizations strings,
    String? title,
    String? body,
    DateTime? expiresAt,
    DateTime? now,
  }) async {
    if (!Platform.isAndroid) return false;
    final ring = ringFor(expiresAt, now ?? DateTime.now());
    if (ring <= Duration.zero) return false;
    try {
      await _local.show(
        id: NotificationIds.offer(jobKey),
        title: title ?? strings.requestTitle,
        body: body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _jobsChannelId,
            strings.notifChannelJobs,
            channelDescription: strings.notifChannelJobsDesc,
            importance: Importance.max,
            priority: Priority.max,
            category: AndroidNotificationCategory.call,
            visibility: NotificationVisibility.public,
            sound: const RawResourceAndroidNotificationSound('new_order'),
            fullScreenIntent: true,
            ongoing: true,
            autoCancel: true,
            timeoutAfter: ring.inMilliseconds,
            additionalFlags: Int32List.fromList([_flagInsistent]),
            actions: [
              AndroidNotificationAction(actionAccept, strings.offerActionAccept,
                  showsUserInterface: true, cancelNotification: true),
              AndroidNotificationAction(
                  actionDecline, strings.offerActionDecline,
                  showsUserInterface: true, cancelNotification: true),
            ],
          ),
        ),
        payload: payload,
      );
      return true;
    } catch (error) {
      debugPrint('offer alert: $error');
      return false;
    }
  }

  /// Stops the offer alert for one job (taken, expired, answered).
  Future<void> cancel(int jobKey) async {
    try {
      await _local.cancel(id: NotificationIds.offer(jobKey));
    } catch (_) {}
  }

  /// Every offer alert still showing (the app came to the front: the
  /// request screen takes over).
  Future<void> cancelAll() async {
    final android = _local.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    try {
      for (final active in await android.getActiveNotifications()) {
        final id = active.id;
        if (id != null && NotificationIds.isOffer(id)) {
          await _local.cancel(id: id, tag: active.tag);
        }
      }
    } catch (_) {}
  }

  /// The FCM SDK draws its own copy of a background offer push (one ding).
  /// Ours rings and has buttons, so the system copy goes; [title] / [body]
  /// limit it to that push's notice when they're known.
  Future<void> dropSystemCopies({String? title, String? body}) async {
    final android = _local.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    try {
      for (final active in await android.getActiveNotifications()) {
        final tag = active.tag ?? '';
        final fromFcm = tag.startsWith('FCM-Notification') ||
            (active.id == 0 && tag.isNotEmpty);
        if (!fromFcm || active.channelId != _jobsChannelId) continue;
        if (title != null && active.title != null && active.title != title) {
          continue;
        }
        if (body != null && active.body != null && active.body != body) {
          continue;
        }
        await _local.cancel(id: active.id ?? 0, tag: active.tag);
      }
    } catch (_) {}
  }

  // ------------------------------------------------- stored background offer

  /// Remembers the last background offer so opening the app (from the
  /// launcher, not the notification) still shows it while it's live.
  static Future<void> store(StoredOffer offer, {SharedPreferences? prefs}) async {
    try {
      final p = prefs ?? await SharedPreferences.getInstance();
      await p.setString(_storeKey, jsonEncode(offer.toJson()));
    } catch (_) {}
  }

  /// Takes (and forgets) the stored offer; null when none or unreadable.
  static Future<StoredOffer?> take({SharedPreferences? prefs}) async {
    try {
      final p = prefs ?? await SharedPreferences.getInstance();
      // Written by the background isolate: re-read the file.
      await p.reload();
      final raw = p.getString(_storeKey);
      if (raw == null) return null;
      await p.remove(_storeKey);
      return StoredOffer.fromJson(jsonDecode(raw));
    } catch (_) {
      return null;
    }
  }

  /// Forgets the stored offer if it's [jobKey]'s (taken / answered).
  static Future<void> forget(int jobKey, {SharedPreferences? prefs}) async {
    try {
      final p = prefs ?? await SharedPreferences.getInstance();
      await p.reload();
      final raw = p.getString(_storeKey);
      if (raw == null) return;
      final stored = StoredOffer.fromJson(jsonDecode(raw));
      if (stored == null || stored.jobKey == jobKey) await p.remove(_storeKey);
    } catch (_) {}
  }
}
