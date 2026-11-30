import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import 'core/bindings/app_binding.dart';
import 'core/i18n/l10n.dart';
import 'core/i18n/locale_controller.dart';
import 'core/navigation/app_nav.dart';
import 'core/notifications/notification_service.dart';
import 'core/routes/app_pages.dart';
import 'core/theme/theme_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  // Also applies the saved appearance (RapidBrand brightness + status bar)
  // and language before the first frame.
  await AppBinding.init();
  Get.locale = Get.find<LocaleController>().locale;
  runApp(RapidMartDeliveryApp(
    initialThemeMode: Get.find<ThemeController>().themeMode,
  ));
  unawaited(AppBinding.startPush());
}

class RapidMartDeliveryApp extends StatelessWidget {
  const RapidMartDeliveryApp({super.key, required this.initialThemeMode});

  final ThemeMode initialThemeMode;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // The operator's brand from /api/bootstrap, not a compiled-in name.
      onGenerateTitle: (context) => context.l10n.brandAppTitle,
      debugShowCheckedModeBanner: false,
      // Both resolve RapidColors for the active RapidBrand brightness, which
      // ThemeController keeps in step with themeMode.
      theme: RapidTheme.light(),
      darkTheme: RapidTheme.dark(),
      themeMode: initialThemeMode,
      locale: Get.locale,
      fallbackLocale: RapidLanguages.fallback.locale,
      supportedLocales: RapidLanguages.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      navigatorObservers: [AppNav.observer],
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
