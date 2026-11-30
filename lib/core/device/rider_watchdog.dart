import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../i18n/l10n.dart';

/// The Dart side of the online watchdog (Android: RiderWatchdog.kt).
///
/// While the rider is online the app runs a location foreground service and
/// heartbeats. If the OS kills the process (OEM battery killers, a swipe
/// from recents on some phones, a crash) both stop silently and the server
/// auto-offlines the rider ~15 minutes later. The watchdog notices sooner:
/// a WorkManager check (every 15 min, and after a reboot or app update)
/// compares the last heartbeat with "still online" and, if the app has gone
/// quiet, posts a "Tap to keep getting jobs" notification that reopens the
/// app — which brings the service back because the profile is online.
///
/// Android doesn't let a backgrounded app restart a location foreground
/// service by itself, so the tap is the restart. On app start the service
/// comes back on its own (RiderState.loadProfile → track).
class RiderWatchdog {
  RiderWatchdog({MethodChannel? channel, bool? enabled})
      : _channel = channel ?? const MethodChannel('rapidmart/rider_device'),
        _enabled = enabled ?? (!kIsWeb && Platform.isAndroid);

  static RiderWatchdog instance = RiderWatchdog();

  final MethodChannel _channel;
  final bool _enabled;
  bool? _online;
  int? _heartbeatSeconds;

  /// Arms (online) or disarms (offline / signed out) the watchdog.
  Future<void> setOnline(bool online, {int heartbeatSeconds = 60}) async {
    if (!_enabled) return;
    if (_online == online && _heartbeatSeconds == heartbeatSeconds) return;
    _online = online;
    _heartbeatSeconds = heartbeatSeconds;
    String? title, body, channelName;
    try {
      final strings = l10n;
      title = strings.watchdogTitle;
      body = strings.watchdogBody;
      channelName = strings.watchdogChannel;
    } catch (_) {}
    try {
      await _channel.invokeMethod<void>('watchdogSetOnline', {
        'online': online,
        'heartbeatSeconds': heartbeatSeconds,
        'title': title,
        'body': body,
        'channelName': channelName,
      });
    } catch (error) {
      debugPrint('watchdog: $error');
    }
  }

  /// A heartbeat went through: the app is alive.
  Future<void> beat() async {
    if (!_enabled || _online != true) return;
    try {
      await _channel.invokeMethod<void>('watchdogBeat');
    } catch (_) {}
  }
}
