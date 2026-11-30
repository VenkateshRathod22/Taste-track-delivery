import 'dart:async';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/account/after_sign_in.dart';
import '../auth/auth_repository.dart';
import '../config/app_config_controller.dart';
import '../i18n/locale_controller.dart';
import '../navigation/app_nav.dart';
import '../notifications/notification_service.dart';
import '../notifications/rider_inbox.dart';
import '../session/session_service.dart';
import '../session/session_store.dart';
import '../state/rider_state.dart';
import '../theme/theme_controller.dart';
import '../realtime/rider_realtime_service.dart';

class AppBinding {
  const AppBinding._();

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final session = SessionStore(prefs);

    Get.put<SessionStore>(session, permanent: true);
    final locale = Get.put<LocaleController>(LocaleController(session: session),
        permanent: true);
    // Early, so strings resolved before the first frame (notification
    // channels, Accept-Language) are already in the saved language.
    Get.locale = locale.locale;
    // Applies the saved appearance (RapidBrand brightness + status bar)
    // before the first frame.
    Get.put<ThemeController>(ThemeController(session: session),
        permanent: true);
    Get.put<AppConfigController>(AppConfigController(session: session),
            permanent: true)
        .refresh();
    Get.put<AuthRepository>(AuthRepository(session: session), permanent: true);
    Get.put<RiderState>(RiderState(), permanent: true);
    // Live jobs, pool and chat (docs/REALTIME.md); opened when the shell shows.
    Get.put<RiderRealtimeService>(RiderRealtimeService(session: session), permanent: true);
    // 401 → reset + sign-in; 403 account codes → re-route.
    Get.put<SessionService>(SessionService(), permanent: true).attach();

    // Registered now, started by [startPush] after runApp so FCM / APNs
    // never hold the first frame.
    Get.put<NotificationService>(NotificationService(), permanent: true);
    // Payout / cash / document / support notices kept on the phone (rider
    // notices are push-only server-side) for the unread hints.
    Get.put<RiderInbox>(RiderInbox(), permanent: true).load();
    // Each time the main shell shows: a pending account deletion is offered
    // for cancelling, then the notification explainer (once per run).
    AppNav.addMainShownListener(() => runAfterSignIn());
    AppNav.addMainShownListener(() => unawaited(Get.find<RiderRealtimeService>().start()));
  }

  /// Called un-awaited right after runApp. The permission prompt comes
  /// later, from the main shell (PushPermissionPrompt).
  static Future<void> startPush() async {
    try {
      final notifications = Get.find<NotificationService>();
      await notifications.init();
      if (Get.find<SessionStore>().accessToken != null) {
        await notifications.registerCurrentToken();
      }
    } catch (_) {
      // Push is optional: a simulator without APNs must still run the app.
    }
  }
}
