import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/proof_of_delivery_controller.dart';
import '../widgets/job_format.dart';
import '../widgets/state_cards.dart';

class ProofOfDeliveryScreen extends GetView<ProofOfDeliveryController> {
  const ProofOfDeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final job = controller.job;
    if (job == null) return Scaffold(backgroundColor: RiderColors.page);
    final amount =
        JobFormat.money(job.collectAmount ?? 0, currency: job.currency);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          children: [
            RiderPageHeader(
              leading: const BackBtn(),
              title: l10n.podTitle,
              trailing: RiderBadge(
                  label: JobFormat.orderNumber(job.number),
                  variant: RiderBadgeVariant.neutral),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 14),
                children: [
                  if (job.awaitingPayment)
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: RiderColors.dangerSoft,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PhosphorIcon(PhosphorIconsFill.warningOctagon,
                              size: 18, color: RiderColors.danger),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(l10n.podUnpaid,
                                style: rText(
                                    size: 13,
                                    weight: FontWeight.w700,
                                    color: RiderColors.danger,
                                    height: 1.4)),
                          ),
                        ],
                      ),
                    ),
                  if (job.collectsAtDoor) ...[
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: RiderColors.codBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: RiderColors.codBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              PhosphorIcon(PhosphorIconsFill.money,
                                  size: 15, color: RiderColors.codText),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(l10n.flowCollectCashLabel,
                                    style: rText(
                                        size: 12,
                                        weight: FontWeight.w800,
                                        color: RiderColors.codText,
                                        letterSpacing: 0.36)),
                              ),
                            ],
                          ),
                          Text(amount,
                              style: rMono(
                                  size: 32,
                                  weight: FontWeight.w700,
                                  color: RiderColors.codAmount)),
                          Text(l10n.podCollectCashHint,
                              style: rText(
                                  size: 12,
                                  weight: FontWeight.w500,
                                  color: RiderColors.codText)),
                        ],
                      ),
                    ),
                    Obx(() => Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                          child: RiderPrimaryBtn(
                            label: controller.cashCollected.value
                                ? l10n.podCashConfirmed(amount)
                                : l10n.podConfirmCash(amount),
                            icon: controller.cashCollected.value
                                ? PhosphorIconsBold.checks
                                : PhosphorIconsBold.check,
                            success: controller.cashCollected.value,
                            ghost: !controller.cashCollected.value,
                            onPressed: () => controller.cashCollected.toggle(),
                          ),
                        )),
                  ],
                  RiderMLabel(l10n.podPhotoLabel),
                  Obx(() {
                    final photo = controller.photo.value;
                    return GestureDetector(
                      onTap: controller.takePhoto,
                      child: Container(
                        height: 170,
                        margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: RiderColors.surface,
                          borderRadius: BorderRadius.circular(18),
                          border:
                              Border.all(color: RiderColors.border, width: 1.5),
                        ),
                        child: photo != null
                            ? Image.file(photo,
                                fit: BoxFit.cover, width: double.infinity)
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  PhosphorIcon(PhosphorIconsRegular.camera,
                                      size: 28, color: RiderColors.primary),
                                  const SizedBox(height: 6),
                                  Text(l10n.podPhotoTitle,
                                      style: rText(
                                          size: 13, weight: FontWeight.w700)),
                                  Text(l10n.podPhotoHint,
                                      style: rText(
                                          size: 11.5,
                                          weight: FontWeight.w500,
                                          color: RiderColors.muted)),
                                ],
                              ),
                      ),
                    );
                  }),
                  Obx(() => controller.photo.value == null
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: TextButton.icon(
                            onPressed: controller.takePhoto,
                            icon: PhosphorIcon(
                                PhosphorIconsBold.arrowCounterClockwise,
                                size: 16,
                                color: RiderColors.primaryStrong),
                            label: Text(l10n.podRetake,
                                style: rText(
                                    size: 13,
                                    weight: FontWeight.w700,
                                    color: RiderColors.primaryStrong)),
                          ),
                        )),
                  const SizedBox(height: 82),
                ],
              ),
            ),
            RiderStickyFooter(
              child: Obx(() => RiderPrimaryBtn(
                    label: l10n.podComplete,
                    icon: PhosphorIconsFill.sealCheck,
                    loading: controller.state.busy.value,
                    onPressed: job.awaitingPayment ||
                            job.collectsAtDoor &&
                                !controller.cashCollected.value
                        ? null
                        : controller.complete,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
