import 'package:get/get.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/i18n/locale_controller.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/navigation/nav_apps.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/session/session_service.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/theme/theme_controller.dart';
import '../../onboarding/data/legal_links.dart';
import '../../onboarding/data/support_contacts.dart';
import '../../onboarding/onboarding_flow.dart';
import '../../../core/notifications/rider_inbox.dart';

class ProfileController extends GetxController {
  RiderState get state => Get.find<RiderState>();
  RiderProfile? get profile => state.profile.value;

  String get languageName => Get.find<LocaleController>().language.nativeName;
  String? get supportPhone => SupportContacts.phone;
  String? get supportEmail => SupportContacts.email;

  void openLanguage() => AppNav.toLanguage();

  /// Replace documents (e.g. one the team rejected) from the profile.
  void manageDocuments() =>
      AppNav.toNamed(AppRoutes.documents, arguments: {'manage': true});

  /// Change payout details; approved riders' changes are re-verified.
  void changePayout() =>
      AppNav.toNamed(AppRoutes.payout, arguments: {'manage': true});

  void openAppearance() => AppNav.toAppearance();

  /// The remembered navigation app, or "Ask every time".
  final navAppName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadNavApp();
    // Unread support replies for the Help badge.
    RiderInbox.maybe?.refreshSupportUnread();
  }

  Future<void> _loadNavApp() async {
    final app = await NavApps.remembered();
    navAppName.value = app == null ? l10n.profileNavAsk : NavApps.label(app);
  }

  Future<void> chooseNavApp() async {
    await NavApps.pickDefault();
    await _loadNavApp();
  }

  /// "Use device setting" / "Light" / "Dark".
  String get appearanceName {
    if (!Get.isRegistered<ThemeController>()) return '';
    return switch (Get.find<ThemeController>().pref.value) {
      AppearancePref.system => l10n.themeSystem,
      AppearancePref.light => l10n.themeLight,
      AppearancePref.dark => l10n.themeDark,
    };
  }

  void openTerms() => LegalLinks.open(LegalLinks.terms);
  void openPrivacy() => LegalLinks.open(LegalLinks.privacy);

  Future<void> callSupport() => SupportContacts.call();
  Future<void> emailSupport() => SupportContacts.sendEmail();

  /// Pull-to-refresh: picks up document reviews and payout verification.
  Future<void> reload() async {
    try {
      await state.loadProfile();
    } catch (error) {
      RiderState.showError(error);
    }
  }

  /// True while sign-out runs (drives the row's spinner).
  bool get signingOut => SessionService.to.busy.value;

  Future<void> signOut() =>
      OnboardingFlow.confirmSignOut(body: l10n.profile2SignOutBody);
}
