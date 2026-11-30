import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/state/rider_state.dart';

/// Support phone and email from the bootstrap: the market's, else the
/// operator's branding.
abstract final class SupportContacts {
  static AppConfigController get _config => Get.find<AppConfigController>();

  static String? get phone => _clean(_config.supportPhone);
  static String? get email => _clean(_config.supportEmail);

  static bool get any => phone != null || email != null;

  static String? _clean(String? value) {
    final text = value?.trim();
    return text == null || text.isEmpty ? null : text;
  }

  static Future<void> call() async {
    final number = phone;
    if (number == null) return;
    await _launch(Uri(scheme: 'tel', path: number.replaceAll(' ', '')));
  }

  static Future<void> sendEmail() async {
    final address = email;
    if (address == null) return;
    await _launch(Uri(scheme: 'mailto', path: address));
  }

  static Future<void> _launch(Uri uri) async {
    var opened = false;
    try {
      opened = await launchUrl(uri);
    } catch (_) {}
    if (!opened) RiderState.toast(l10n.onbCannotOpen(uri.path));
  }
}
