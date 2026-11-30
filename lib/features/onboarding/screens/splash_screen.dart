import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onPrimary = RiderColors.onPrimary;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Always on the brand colour, so light icons in both themes.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: RiderColors.primary,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                    color: onPrimary, borderRadius: BorderRadius.circular(20)),
                child: Center(
                    child: PhosphorIcon(PhosphorIconsFill.moped,
                        size: 36, color: RiderColors.primary)),
              ),
              const SizedBox(height: 18),
              BrandLogo(
                height: 44,
                onDark: true,
                fallback: Text(
                  context.l10n.brandAppTitle,
                  textAlign: TextAlign.center,
                  style: rText(
                      size: 22, weight: FontWeight.w800, color: onPrimary),
                ),
              ),
              Obx(() {
                if (!controller.failed.value) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 28),
                    child: SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.4, color: onPrimary)),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.fromLTRB(40, 24, 40, 0),
                  child: Column(
                    children: [
                      Text(
                        context.l10n.brandSplashFailed,
                        textAlign: TextAlign.center,
                        style: rText(
                            size: 13.5,
                            weight: FontWeight.w600,
                            color: onPrimary,
                            height: 1.45),
                      ),
                      const SizedBox(height: 14),
                      RiderPrimaryBtn(
                          label: context.l10n.actionRetry,
                          onPressed: controller.start,
                          ghost: true,
                          expand: false),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
