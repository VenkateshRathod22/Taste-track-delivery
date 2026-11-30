import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

/// Rider design tokens. Each reads the active brightness from [RapidBrand],
/// so the whole app follows the light/dark setting. These are getters, not
/// constants — don't use them inside `const`.
abstract final class RiderColors {
  static bool get _dark => RapidBrand.brightness == Brightness.dark;
  static Color _c(int light, int dark) => Color(_dark ? dark : light);

  static Color get primary => const Color(0xFFE8590C);
  static Color get primaryStrong => _c(0xFFC2410C, 0xFFFF8A4C);
  static Color get primarySoft => _c(0xFFFDEEE3, 0xFF3A2416);
  static Color get ink => _c(0xFF1A1512, 0xFFF3EEEA);
  static Color get muted => _c(0xFF8A8078, 0xFFA89F97);
  static Color get border => _c(0xFFEEE8E2, 0xFF34302C);
  static Color get field => _c(0xFFF6F2EE, 0xFF26231F);
  static Color get surface => _c(0xFFFFFFFF, 0xFF1C1A18);
  static Color get page => _c(0xFFF6F2EE, 0xFF121110);
  static Color get success => _c(0xFF16A34A, 0xFF34C46A);
  static Color get successSoft => _c(0xFFDCFCE7, 0xFF15301F);
  static Color get successText => _c(0xFF0F7A3A, 0xFF7EE2A1);
  static Color get warning => _c(0xFFB4790B, 0xFFE0A63A);
  static Color get warningSoft => _c(0xFFFBEFCE, 0xFF332812);
  static Color get warningText => _c(0xFF7A5209, 0xFFF1C877);
  static Color get danger => _c(0xFFDC3B3B, 0xFFF06A6A);
  static Color get dangerSoft => _c(0xFFFDE4E4, 0xFF3A1A1A);
  static Color get info => _c(0xFF2563EB, 0xFF6B9BFF);
  static Color get infoSoft => _c(0xFFE6EDFD, 0xFF17223D);
  static Color get infoTitle => _c(0xFF1E3A8A, 0xFFBFD2FF);
  static Color get infoSub => _c(0xFF3355A8, 0xFF94AEEA);
  static Color get codBg => _c(0xFFFEF3C7, 0xFF33280F);
  static Color get codBorder => _c(0xFFF5D98A, 0xFF5C4614);
  static Color get codText => _c(0xFF92600A, 0xFFF1C877);
  static Color get codAmount => _c(0xFF7A4E08, 0xFFFFD98A);
  static Color get mapStripeA => _c(0xFFECE6DF, 0xFF221F1C);
  static Color get mapStripeB => _c(0xFFF1ECE5, 0xFF1A1816);

  /// Brand gradient stops (balance card): a lighter glow and a deep end that
  /// stay the same in both modes so white text keeps its contrast.
  static Color get primaryGlow => const Color(0xFFF4712E);
  static Color get primaryDeep => const Color(0xFFC2410C);

  /// Online / offline availability bar gradients (white text on top).
  static Color get onlineDeep => _c(0xFF12864A, 0xFF136B3C);
  static Color get offlineStart => _c(0xFF4A4038, 0xFF3A332D);
  static Color get offlineEnd => _c(0xFF1A1512, 0xFF26211D);

  /// Text/icons drawn on [primary].
  static Color get onPrimary => Colors.white;

  /// Status bar icons that stay readable on [page].
  static SystemUiOverlayStyle get overlay =>
      (_dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent);
}
