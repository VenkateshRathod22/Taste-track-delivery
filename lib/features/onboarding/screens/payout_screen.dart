import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/onboarding_widgets.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/payout_controller.dart';
import '../onboarding_flow.dart';
import '../widgets/onb_widgets.dart';

class PayoutScreen extends GetView<PayoutController> {
  const PayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final manage = controller.manage;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: RiderOnbScaffold(
        body: AutofillGroup(
          child: ListView(
            children: [
              OnbTopBar(
                  onBack: controller.back,
                  onSignOut: manage ? null : controller.signOut),
              RiderOnbHeader(
                  kicker: manage
                      ? l10n.profile2Payout
                      : l10n.onbStep(4, OnboardingFlow.totalSteps),
                  title: l10n.payout2Title,
                  subtitle: l10n.payoutSubtitle),
              if (!manage) const RiderSteps5(step: 4),
              if (manage) const SizedBox(height: 10),
              if (controller.profile?.payoutPendingVerification ?? false)
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 12),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: RiderBadge(
                        label: l10n.payout2PendingVerification,
                        variant: RiderBadgeVariant.warning,
                        icon: PhosphorIconsRegular.clock),
                  ),
                ),
              Obx(() => Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                    child: Row(
                      children: [
                        Expanded(
                            child: _methodChip(
                                l10n.payoutMobileWallet,
                                PhosphorIconsRegular.deviceMobile,
                                'mobile_wallet')),
                        const SizedBox(width: 10),
                        Expanded(
                            child: _methodChip(l10n.payoutBank,
                                PhosphorIconsRegular.bank, 'bank')),
                      ],
                    ),
                  )),
              RiderField(
                  label: l10n.fieldAccountHolder,
                  child: OnbInput(
                    controller: controller.holder,
                    maxLength: 160,
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.name],
                  )),
              Obx(() => RiderField(
                    label: controller.isBank
                        ? l10n.fieldBankName
                        : l10n.fieldWalletName,
                    child: OnbInput(
                      controller: controller.provider,
                      maxLength: 160,
                      textCapitalization: TextCapitalization.words,
                      hint: controller.isBank
                          ? l10n.payout2BankHint
                          : l10n.payout2WalletHint,
                    ),
                  )),
              Obx(() {
                final bank = controller.isBank;
                final masked = controller.savedMasked;
                return RiderField(
                  label:
                      bank ? l10n.fieldAccountNumber : l10n.fieldWalletNumber,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      OnbInput(
                        // A fresh field per method so the keyboard switches.
                        key: ValueKey('account-${controller.method.value}'),
                        controller: controller.account,
                        mono: true,
                        ltr: true,
                        maxLength: 64,
                        textInputAction: TextInputAction.done,
                        keyboardType: bank
                            ? TextInputType.visiblePassword
                            : TextInputType.phone,
                        textCapitalization: bank
                            ? TextCapitalization.characters
                            : TextCapitalization.none,
                        inputFormatters: bank
                            ? const [AsciiDigitsFormatter()]
                            : const [DigitsFormatter(allowSpaces: true)],
                        hint: masked ??
                            (bank
                                ? l10n.payout2AccountHint
                                : l10n.payout2WalletNumberHint),
                      ),
                      if (masked != null)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(
                              start: 4, top: 6),
                          child: Text(l10n.payout2KeepSaved(ltr(masked)),
                              style: rText(
                                  size: 11.5,
                                  weight: FontWeight.w500,
                                  color: RiderColors.muted)),
                        ),
                    ],
                  ),
                );
              }),
              if (controller.needsReverification)
                RiderInfoBar(
                    icon: PhosphorIconsFill.info, text: l10n.payout2Reverify),
              RiderInfoBar(
                  icon: PhosphorIconsFill.lockKey, text: l10n.payoutPrivacy),
              const SizedBox(height: 82),
            ],
          ),
        ),
        footer: RiderStickyFooter(
          child: Obx(() => RiderPrimaryBtn(
                label: manage ? l10n.payout2Save : l10n.payoutSubmit,
                icon: manage
                    ? PhosphorIconsBold.check
                    : PhosphorIconsBold.paperPlaneTilt,
                loading: controller.saving.value,
                onPressed: controller.submit,
              )),
        ),
      ),
    );
  }

  Widget _methodChip(String label, IconData icon, String value) {
    final selected = controller.method.value == value;
    return Material(
      color: selected ? RiderColors.primarySoft : RiderColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
            color: selected ? RiderColors.primary : RiderColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => controller.method.value = value,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 6),
          child: Column(
            children: [
              PhosphorIcon(icon,
                  size: 22,
                  color:
                      selected ? RiderColors.primaryStrong : RiderColors.ink),
              const SizedBox(height: 6),
              Text(label,
                  textAlign: TextAlign.center,
                  style: rText(
                      size: 13,
                      weight: FontWeight.w700,
                      color: selected
                          ? RiderColors.primaryStrong
                          : RiderColors.ink)),
            ],
          ),
        ),
      ),
    );
  }
}
