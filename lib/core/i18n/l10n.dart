import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../config/app_config_controller.dart';

export '../../l10n/generated/app_localizations.dart';

extension L10nContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  /// "Forward" arrow for continue buttons; points left in Arabic.
  IconData get forwardArrow =>
      isRtl ? PhosphorIconsBold.arrowLeft : PhosphorIconsBold.arrowRight;
}

/// For controllers and snackbars without a BuildContext in hand. Resolves
/// the app's current language even when no widget tree is mounted yet
/// (cold start, push handlers).
AppLocalizations get l10n {
  final context = Get.context;
  if (context != null) {
    final found = Localizations.of<AppLocalizations>(context, AppLocalizations);
    if (found != null) return found;
  }
  return l10nFor(Get.locale ?? RapidLanguages.fallback.locale);
}

/// Strings for an explicit [locale] — e.g. notification channels rebuilt
/// right after a language change, before the tree has re-rendered.
AppLocalizations l10nFor(Locale locale) {
  try {
    return lookupAppLocalizations(locale);
  } catch (_) {
    return lookupAppLocalizations(RapidLanguages.fallback.locale);
  }
}

/// Wraps [text] in a left-to-right isolate (LRI … PDI) so phone numbers,
/// plates, IBANs, masked accounts and job numbers keep their digit order
/// inside an Arabic sentence. Use for values passed into translated copy:
/// `l10n.signInCodeSubtitle(ltr(phone))`.
String ltr(String text) => text.isEmpty ? text : '\u2066$text\u2069';

/// The operator's name for `{brand}` placeholders.
String get brandName => AppConfigController.siteTitle;

/// Resolves the error keys [AuthRepository.errorKey] returns; anything else is
/// already a sentence from the server and is shown as-is.
extension AuthErrorText on AppLocalizations {
  String authError(String key) => switch (key) {
        'authErrorInvalidPhone' => authErrorInvalidPhone,
        'authErrorWrongCode' => authErrorWrongCode,
        'authErrorCodeExpired' => authErrorCodeExpired,
        'authErrorTooMany' => authErrorTooMany,
        'authErrorWrongAccount' => authErrorWrongAccount,
        'authErrorBanned' => authErrorBanned,
        'authErrorGeneric' => authErrorGeneric,
        'errorOffline' => errorOffline,
        'errorGeneric' => errorGeneric,
        'accountDeleteReauthNeeded' => accountDeleteReauthNeeded,
        '' => authErrorGeneric,
        _ => key,
      };

  /// Rider document types from the API (`national_id`, …). Unknown types get
  /// a generic label rather than the raw key.
  String documentLabel(String type) => switch (type) {
        'national_id' => docNationalId,
        'driving_license' => docDrivingLicense,
        'vehicle_registration' => docVehicleRegistration,
        'profile_photo' => docProfilePhoto,
        _ => coreDocOther,
      };

  String documentHint(String type) => switch (type) {
        'national_id' => docHintNationalId,
        'driving_license' => docHintLicense,
        'vehicle_registration' => docHintRegistration,
        'profile_photo' => docHintPhoto,
        _ => sourceCamera,
      };

  String vehicleLabel(String type) => switch (type) {
        'bike' => vehicleBike,
        'car' => vehicleCar,
        'bicycle' => vehicleBicycle,
        'walk' => vehicleWalk,
        _ => coreVehicleOther,
      };

  /// "{brand} Rider" etc. with the operator's name filled in.
  String get brandAppTitle => appTitleBrand(brandName);
  String get brandSignInHeadline => appSignInHeadline(brandName);
  String get brandCashSettleSteps => appCashSettleSteps(brandName);
  String get brandSplashFailed => appSplashFailed(brandName);
}
