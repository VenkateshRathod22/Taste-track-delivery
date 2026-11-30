import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../../core/navigation/app_nav.dart';

/// System / Light / Dark. Opened with `AppNav.toAppearance()`.
class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ThemeController>();
    final l10n = context.l10n;
    final options = [
      (
        AppearancePref.system,
        PhosphorIconsRegular.deviceMobile,
        l10n.themeSystem
      ),
      (AppearancePref.light, PhosphorIconsRegular.sun, l10n.themeLight),
      (AppearancePref.dark, PhosphorIconsRegular.moon, l10n.themeDark),
    ];
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RiderPageHeader(
              leading: RiderIconBtn(
                  icon: context.isRtl
                      ? PhosphorIconsRegular.arrowRight
                      : PhosphorIconsRegular.arrowLeft,
                  plain: true,
                  onTap: AppNav.back),
              title: l10n.themeAppearance,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 12),
              child: Text(l10n.themeAppearanceSubtitle,
                  style: rText(
                      size: 13,
                      weight: FontWeight.w500,
                      color: RiderColors.muted)),
            ),
            Expanded(
              child: Obx(() {
                final selected = controller.pref.value;
                return ListView(
                  children: [
                    for (final (pref, icon, label) in options)
                      RiderCard(
                        onTap: () => controller.setPref(pref),
                        borderColor: pref == selected
                            ? RiderColors.primary
                            : RiderColors.border,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 14),
                        child: Row(
                          children: [
                            PhosphorIcon(icon,
                                size: 22, color: RiderColors.ink),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(label,
                                  style:
                                      rText(size: 15, weight: FontWeight.w700)),
                            ),
                            if (pref == selected)
                              PhosphorIcon(PhosphorIconsFill.checkCircle,
                                  size: 22, color: RiderColors.primary),
                          ],
                        ),
                      ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
