import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../session/session_store.dart';
import 'rider_colors.dart';

enum AppearancePref { system, light, dark }

/// Light / dark / follow-the-device. A device preference, so it survives
/// sign-out. Keeps [RapidBrand.brightness] (which every [RiderColors] and
/// `RapidColors` getter reads), the Material theme mode and the status bar
/// in step.
class ThemeController extends GetxController with WidgetsBindingObserver {
  ThemeController({required SessionStore session}) : _session = session {
    pref.value = AppearancePref.values.firstWhere(
      (p) => p.name == _session.themeMode,
      orElse: () => AppearancePref.system,
    );
    // Before the first frame, so nothing paints in the wrong brightness.
    _applyBrightness();
    WidgetsBinding.instance.addObserver(this);
  }

  final SessionStore _session;
  final pref = AppearancePref.system.obs;

  Brightness get brightness => switch (pref.value) {
        AppearancePref.light => Brightness.light,
        AppearancePref.dark => Brightness.dark,
        AppearancePref.system =>
          WidgetsBinding.instance.platformDispatcher.platformBrightness,
      };

  /// Always explicit so Material's theme can't disagree with [RapidBrand].
  ThemeMode get themeMode =>
      brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light;

  Future<void> setPref(AppearancePref value) async {
    if (pref.value == value) return;
    pref.value = value;
    await _session.setThemeMode(value.name);
    _applyAndRebuild();
  }

  @override
  void didChangePlatformBrightness() {
    if (pref.value == AppearancePref.system) _applyAndRebuild();
  }

  void _applyBrightness() {
    RapidBrand.setBrightness(brightness);
    SystemChrome.setSystemUIOverlayStyle(RiderColors.overlay);
  }

  void _applyAndRebuild() {
    final before = RapidBrand.brightness;
    _applyBrightness();
    if (before == RapidBrand.brightness) return;
    Get.changeThemeMode(themeMode);
    Get.forceAppUpdate();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}
