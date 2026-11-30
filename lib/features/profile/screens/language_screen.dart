import 'package:circle_flags/circle_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/config/app_bootstrap.dart';
import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/i18n/locale_controller.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';

/// Languages to offer in the picker: bundled languages the operator also
/// enabled, or every bundled language when the backend hasn't set up its
/// `languages` list yet (absent `/api/bootstrap.languages`).
List<RapidLanguage> _pickerLanguages() {
  final enabled = Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().enabledLanguages
      : const <BootstrapLanguage>[];
  if (enabled.isEmpty) return RapidLanguages.supported;
  final enabledCodes = enabled.map((l) => l.code).toSet();
  final filtered =
      RapidLanguages.supported.where((l) => enabledCodes.contains(l.code));
  // A backend that enabled only languages this app hasn't bundled yet would
  // otherwise leave the picker empty — fall back to every bundled language.
  return filtered.isEmpty ? RapidLanguages.supported : filtered.toList();
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LocaleController>();
    final l10n = context.l10n;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RiderPageHeader(
              leading: RiderIconBtn(
                  icon: isRtl
                      ? PhosphorIconsRegular.arrowRight
                      : PhosphorIconsRegular.arrowLeft,
                  plain: true,
                  onTap: () => Get.key.currentState?.maybePop()),
              title: l10n.profileLanguage,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 12),
              child: Text(l10n.languageSubtitle,
                  style: rText(
                      size: 13,
                      weight: FontWeight.w500,
                      color: RiderColors.muted)),
            ),
            Expanded(
              child: Obx(() {
                final selected = controller.language.code;
                return ListView(
                  children: [
                    for (final language in _pickerLanguages())
                      RiderCard(
                        onTap: () async {
                          await controller.setLanguage(language);
                          Get.key.currentState?.maybePop();
                          RiderState.toast(AppLocalizations.of(Get.context!)
                              .languageApplied);
                        },
                        borderColor: language.code == selected
                            ? RiderColors.primary
                            : RiderColors.border,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 13),
                        child: Row(
                          children: [
                            CircleFlag(language.countryCode, size: 28),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(language.nativeName,
                                      style: rText(
                                          size: 15, weight: FontWeight.w700)),
                                  Text(language.englishName,
                                      style: rText(
                                          size: 12,
                                          weight: FontWeight.w500,
                                          color: RiderColors.muted)),
                                ],
                              ),
                            ),
                            if (language.code == selected)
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
