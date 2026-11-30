import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/onboarding_widgets.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/vehicle_controller.dart';
import '../onboarding_flow.dart';
import '../widgets/onb_widgets.dart';

class VehicleScreen extends GetView<VehicleController> {
  const VehicleScreen({super.key});

  static const _icons = {
    'bike': PhosphorIconsRegular.moped,
    'car': PhosphorIconsRegular.car,
    'bicycle': PhosphorIconsRegular.bicycle,
    'walk': PhosphorIconsRegular.personSimpleWalk,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: RiderOnbScaffold(
        body: ListView(
          children: [
            OnbTopBar(onBack: controller.back, onSignOut: controller.signOut),
            RiderOnbHeader(
                kicker: l10n.onbStep(2, OnboardingFlow.totalSteps),
                title: l10n.vehicleTitle,
                subtitle: l10n.vehicleSubtitle),
            const RiderSteps5(step: 2),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Text(l10n.vehicleType,
                  style: rText(
                      size: 12,
                      weight: FontWeight.w700,
                      color: RiderColors.muted)),
            ),
            Obx(() => Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final type in VehicleController.types)
                        RiderVehicleChip(
                          label: l10n.vehicleLabel(type),
                          icon: _icons[type]!,
                          selected: controller.type.value == type,
                          onTap: () => controller.type.value = type,
                        ),
                    ],
                  ),
                )),
            Obx(() => Column(
                  children: [
                    if (controller.motorised) ...[
                      RiderField(
                          label: l10n.fieldPlate,
                          child: OnbInput(
                            controller: controller.plate,
                            mono: true,
                            ltr: true,
                            maxLength: 32,
                            textCapitalization: TextCapitalization.characters,
                            inputFormatters: const [AsciiDigitsFormatter()],
                          )),
                      RiderField(
                          label: l10n.fieldLicense,
                          child: OnbInput(
                            controller: controller.license,
                            mono: true,
                            ltr: true,
                            maxLength: 64,
                            textCapitalization: TextCapitalization.characters,
                            inputFormatters: const [AsciiDigitsFormatter()],
                          )),
                    ],
                    RiderField(
                        label: l10n.fieldVehicleModel,
                        child: OnbInput(
                            controller: controller.model,
                            maxLength: 80,
                            hint: l10n.onbVehicleModelHint)),
                    RiderField(
                        label: l10n.fieldVehicleColor,
                        child: OnbInput(
                            controller: controller.color,
                            maxLength: 40,
                            textInputAction: TextInputAction.done)),
                  ],
                )),
            const SizedBox(height: 82),
          ],
        ),
        footer: RiderStickyFooter(
          child: Obx(() => RiderPrimaryBtn(
                label: l10n.actionContinue,
                icon: context.forwardArrow,
                loading: controller.saving.value,
                onPressed: controller.continueNext,
              )),
        ),
      ),
    );
  }
}
