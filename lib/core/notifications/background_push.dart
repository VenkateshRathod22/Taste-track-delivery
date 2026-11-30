import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/generated/app_localizations.dart';
import 'offer_alerts.dart';
import 'push_kinds.dart';
import 'rider_inbox.dart';

/// Pushes that arrive while the app is in the background or closed. Runs in
/// FCM's background isolate (no GetX, no widgets), so it only touches the
/// notification tray and shared preferences, and relays the push to the
/// app's main isolate when it's alive (backgrounded with the online
/// service running) so its state catches up at once.
///
/// * A job offer (Android): the ringing, full-screen [OfferAlerts] alert,
///   respecting the offer's expiry, and remembered so opening the app shows
///   the request while it's live. The FCM SDK's own one-ding copy goes.
/// * Taken / cancelled / unassigned / expired: that job's alert stops.
/// * Payouts, cash, documents, support, account: recorded in [RiderInbox].
abstract final class BackgroundPush {
  /// The main isolate's port (registered by NotificationService).
  static const portName = 'rapidmart_rider_push';

  static Future<void> handle(Map<String, dynamic> data,
      {String? title, String? body}) async {
    try {
      DartPluginRegistrant.ensureInitialized();
    } catch (_) {}
    final strings = data.map((k, v) => MapEntry(k, v?.toString() ?? ''));
    final type = strings['type'] ?? strings['kind'];
    final jobKey = PushKinds.jobKey(strings);

    // The app is alive in the background: let it update its own state.
    final mainPort = IsolateNameServer.lookupPortByName(portName);
    mainPort?.send(<String, String>{
      ...strings,
      if (title != null) '_title': title,
      if (body != null) '_body': body,
    });

    SharedPreferences? prefs;
    try {
      prefs = await SharedPreferences.getInstance();
    } catch (_) {}

    if (PushKinds.isOffer(type)) {
      if (jobKey != null && Platform.isAndroid) {
        await _offer(strings, jobKey, title: title, body: body, prefs: prefs);
      }
      return;
    }
    if (PushKinds.endsOffer(type) && jobKey != null) {
      await OfferAlerts.instance.cancel(jobKey);
      await OfferAlerts.forget(jobKey, prefs: prefs);
    }
    await RiderInbox.recordPush(strings,
        title: title, body: body, prefs: prefs);
  }

  static Future<void> _offer(Map<String, String> data, int jobKey,
      {String? title, String? body, SharedPreferences? prefs}) async {
    final now = DateTime.now();
    final expiresAt = PushKinds.expiresAt(data, now: now);
    final offer =
        StoredOffer(data: data, receivedAt: now, expiresAt: expiresAt);
    if (!offer.isLive(now)) return;
    final locale = prefs?.getString('language_code');
    final strings = _strings(locale);
    await _ensureInitialized();
    final shown = await OfferAlerts.instance.show(
      jobKey: jobKey,
      payload: PushKinds.offerPayload(data),
      strings: strings,
      title: title,
      body: body,
      expiresAt: expiresAt,
      now: now,
    );
    if (!shown) return;
    await OfferAlerts.store(offer, prefs: prefs);
    // The SDK may draw its copy just after this handler starts.
    await OfferAlerts.instance.dropSystemCopies(title: title, body: body);
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    await OfferAlerts.instance.dropSystemCopies(title: title, body: body);
  }

  static bool _initialized = false;

  static Future<void> _ensureInitialized() async {
    if (_initialized) return;
    try {
      await FlutterLocalNotificationsPlugin().initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
      );
      _initialized = true;
    } catch (error) {
      debugPrint('background notifications: $error');
    }
  }

  static AppLocalizations _strings(String? languageCode) {
    final code = (languageCode == null || languageCode.isEmpty)
        ? PlatformDispatcher.instance.locale.languageCode
        : languageCode;
    try {
      return lookupAppLocalizations(Locale(code));
    } catch (_) {
      return lookupAppLocalizations(RapidLanguages.fallback.locale);
    }
  }
}

/// Lets the main isolate hear background pushes (see [BackgroundPush]).
class BackgroundPushRelay {
  BackgroundPushRelay(this.onPush);

  final void Function(Map<String, String> data) onPush;
  ReceivePort? _port;

  void start() {
    if (_port != null) return;
    try {
      final port = ReceivePort();
      IsolateNameServer.removePortNameMapping(BackgroundPush.portName);
      IsolateNameServer.registerPortWithName(
          port.sendPort, BackgroundPush.portName);
      port.listen((message) {
        if (message is Map) {
          onPush(message.map((k, v) => MapEntry(k.toString(), v.toString())));
        }
      });
      _port = port;
    } catch (error) {
      debugPrint('push relay: $error');
    }
  }

  void stop() {
    IsolateNameServer.removePortNameMapping(BackgroundPush.portName);
    _port?.close();
    _port = null;
  }
}
