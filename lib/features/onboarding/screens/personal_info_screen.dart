import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/onboarding_widgets.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/personal_info_controller.dart';
import '../onboarding_flow.dart';
import '../widgets/onb_widgets.dart';

class PersonalInfoScreen extends GetView<PersonalInfoController> {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: RiderOnbScaffold(
        body: AutofillGroup(
          child: ListView(
            children: [
              OnbTopBar(onSignOut: controller.signOut),
              RiderOnbHeader(
                  kicker: l10n.onbStep(1, OnboardingFlow.totalSteps),
                  title: l10n.personalTitle,
                  subtitle: l10n.personalSubtitle),
              const RiderSteps5(step: 1),
              if (controller.rejectionReason != null)
                RiderInfoBar(
                    icon: PhosphorIconsFill.warningCircle,
                    text:
                        l10n.applicationRejected(controller.rejectionReason!)),
              RiderField(
                  label: l10n.fieldFullName,
                  child: OnbInput(
                    controller: controller.name,
                    maxLength: 160,
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.name],
                  )),
              RiderField(
                  label: l10n.fieldPhone,
                  child: OnbInput(
                      value: controller.phone,
                      mono: true,
                      ltr: true,
                      readOnly: true)),
              RiderField(
                  label: l10n.fieldEmailOptional,
                  child: Obx(() => OnbInput(
                        controller: controller.email,
                        ltr: true,
                        maxLength: 190,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        errorText: controller.emailError.value,
                        onChanged: (_) => controller.emailError.value = null,
                      ))),
              RiderField(
                  label: l10n.zoneLabel,
                  child: Obx(() => OnbPickerField(
                        value: controller.zone.value?.name,
                        hint: l10n.zoneHint,
                        errorText: controller.zoneError.value,
                        onTap: () => controller.chooseZone(context),
                      ))),
              RiderField(
                  label: l10n.fieldCity,
                  child: OnbInput(
                    controller: controller.city,
                    maxLength: 120,
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.addressCity],
                  )),
              RiderField(
                  label: l10n.onbDateOfBirth,
                  child: Obx(() {
                    final date = controller.dateOfBirth.value;
                    return OnbPickerField(
                      value: date == null
                          ? null
                          : formatDateOfBirth(context, date),
                      hint: l10n.onbDateOfBirthHint,
                      icon: PhosphorIconsRegular.calendarBlank,
                      onTap: () => controller.chooseDateOfBirth(context),
                    );
                  })),
              const SizedBox(height: 82),
            ],
          ),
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
