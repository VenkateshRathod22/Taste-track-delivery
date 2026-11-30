import 'dart:ui';

import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../notifications/notification_service.dart';
import '../session/session_store.dart';

/// The rider's language. A device preference, so signing out keeps it.
class LocaleController extends GetxController {
  LocaleController({required SessionStore session}) : _session = session;

  final SessionStore _session;

  late final Rx<RapidLanguage> _language = _initial().obs;

  RapidLanguage get language => _language.value;
  Locale get locale => _language.value.locale;

  /// Priority: the rider's own saved choice; then the device locale, if it's
  /// one we ship; then the operator's default language from a cached
  /// bootstrap (set before this runs on a prior launch); then English.
  RapidLanguage _initial() {
    final saved = _session.languageCode;
    if (saved != null) return RapidLanguages.byCode(saved);

    final deviceCode = PlatformDispatcher.instance.locale.languageCode;
    for (final language in RapidLanguages.supported) {
      if (language.code == deviceCode) return language;
    }

    final backendDefault = _cachedBackendDefaultCode();
    if (backendDefault != null) {
      for (final language in RapidLanguages.supported) {
        if (language.code == backendDefault) return language;
      }
    }

    return RapidLanguages.fallback;
  }

  /// Reads the `is_default` language straight out of the last cached
  /// bootstrap JSON — `AppConfigController` hasn't been created yet when this
  /// runs (see `AppBinding.init`), so this avoids depending on it.
  String? _cachedBackendDefaultCode() {
    final cached = _session.bootstrapJson;
    final languages = cached?['languages'];
    if (languages is! List) return null;
    for (final entry in languages) {
      if (entry is Map && entry['is_default'] == true) {
        final code = entry['code'];
        if (code is String && code.isNotEmpty) return code;
      }
    }
    return null;
  }

  Future<void> setLanguage(RapidLanguage next) async {
    if (next.code == _language.value.code) return;
    _language.value = next;
    await _session.setLanguageCode(next.code);
    await Get.updateLocale(next.locale);
    // Channel names live in Android settings; rename them too.
    await NotificationService.maybe?.refreshChannels(next.locale);
  }
}
