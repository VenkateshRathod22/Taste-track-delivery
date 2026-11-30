import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// An offer's full-screen alert opens the app over the lock screen
/// (MainActivity, Android). Once the request is answered the app goes back
/// behind the lock screen.
abstract final class LockScreen {
  static const _channel = MethodChannel('rapidmart/rider_device');

  static Future<void> release() async {
    if (kIsWeb || !Platform.isAndroid) return;
    try {
      await _channel
          .invokeMethod<void>('setShowOverLockScreen', {'show': false});
    } catch (_) {}
  }
}
