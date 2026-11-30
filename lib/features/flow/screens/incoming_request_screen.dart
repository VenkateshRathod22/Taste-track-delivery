import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/incoming_request_controller.dart';
import '../widgets/job_format.dart';

class IncomingRequestScreen extends GetView<IncomingRequestController> {
  const IncomingRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final job = controller.job;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // A dark hero in both themes: ink on light, the page colour on dark.
    final heroBg = dark ? RiderColors.page : RiderColors.ink;
    final heroFg = dark ? RiderColors.ink : RiderColors.surface;
    if (job == null) return Scaffold(backgroundColor: heroBg);
    final distance =
        job.distanceKm != null ? JobFormat.distance(job.distanceKm!) : null;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: heroBg,
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                  24, MediaQuery.paddingOf(context).top + 26, 24, 18),
              child: Column(
                children: [
                  Obx(() => SizedBox(
                        width: 96,
                        height: 96,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox.expand(
                              child: CircularProgressIndicator(
                                value:
                                    controller.seconds.value / controller.total,
                                strokeWidth: 4,
                                color: RiderColors.primary,
                                backgroundColor: heroFg.withValues(alpha: 0.15),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(JobFormat.number(controller.seconds.value),
                                    style: rMono(
                                        size: 26,
                                        weight: FontWeight.w700,
                                        color: heroFg)),
                                Text(l10n.jobSecondsShort,
                                    style: rText(
                                        size: 10,
                                        weight: FontWeight.w600,
                                        color: heroFg.withValues(alpha: 0.55))),
                              ],
                            ),
                          ],
                        ),
                      )),
                  const SizedBox(height: 14),
                  Text(
                      job.isParcel
                          ? l10n.parcelRequestTitle
                          : l10n.requestTitle,
                      style: rText(
                          size: 20, weight: FontWeight.w800, color: heroFg)),
                  const SizedBox(height: 4),
                  Text(
                    job.pickupName == null
                        ? l10n.requestSubtitleGeneric
                        : l10n.requestSubtitle(job.pickupName!),
                    textAlign: TextAlign.center,
                    style: rText(
                        size: 13,
                        weight: FontWeight.w500,
                        color: heroFg.withValues(alpha: 0.7)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                    20, 20, 20, 20 + MediaQuery.paddingOf(context).bottom),
                decoration: BoxDecoration(
                  color: RiderColors.surface,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              if (job.isCod)
                                RiderBadge(
                                    label: l10n.badgeCollect(JobFormat.money(
                                        job.collectAmount ?? 0,
                                        currency: job.currency)),
                                    variant: RiderBadgeVariant.cod,
                                    icon: PhosphorIconsFill.money)
                              else
                                RiderBadge(
                                    label: l10n.badgePrepaid,
                                    variant: RiderBadgeVariant.prepaid,
                                    icon: PhosphorIconsFill.checkCircle),
                              if (job.isParcel) ...[
                                RiderBadge(
                                    label: l10n.parcelBadge,
                                    variant: RiderBadgeVariant.primary,
                                    icon: PhosphorIconsFill.package),
                                if (job.collectAt == 'pickup')
                                  RiderMetaChip(
                                      label: l10n.parcelCashAtPickup,
                                      icon: PhosphorIconsRegular.handCoins),
                              ] else if (job.itemCount > 0)
                                RiderBadge(
                                    label: l10n.itemCount(job.itemCount),
                                    variant: RiderBadgeVariant.neutral),
                              if (distance != null)
                                RiderMetaChip(
                                    label: l10n.jobApproxDistance(distance),
                                    icon: PhosphorIconsRegular.mapPinLine),
                            ],
                          ),
                          const SizedBox(height: 14),
                          if (job.pickupName != null || job.isParcel)
                            RiderRouteStop(
                                name:
                                    job.pickupName ?? l10n.parcelSenderFallback,
                                address: job.pickupSummary ?? '',
                                isPickup: true,
                                showLine: true),
                          RiderRouteStop(
                              name: job.isOffer
                                  ? l10n.jobDropArea
                                  : job.dropName ?? l10n.customerFallback,
                              address: job.dropSummary ?? '',
                              isPickup: false,
                              showLine: false),
                          if (job.isOffer) ...[
                            const SizedBox(height: 12),
                            Text(l10n.jobDetailsAfterAccept,
                                style: rText(
                                    size: 11.5,
                                    weight: FontWeight.w500,
                                    color: RiderColors.muted,
                                    height: 1.4)),
                          ],
                          if (controller.blockedByCashCap ||
                              controller.blockedByJobLimit) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: RiderColors.dangerSoft,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  PhosphorIcon(PhosphorIconsFill.warning,
                                      size: 16, color: RiderColors.danger),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                        controller.blockedByJobLimit
                                            ? l10n.jobMaxActive(
                                                controller.state.maxActiveJobs)
                                            : l10n.jobCashCapReached,
                                        style: rText(
                                            size: 12.5,
                                            weight: FontWeight.w600,
                                            color: RiderColors.danger,
                                            height: 1.4)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Divider(color: RiderColors.border),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Row(
                        children: [
                          Text(l10n.requestPayout,
                              style: rText(
                                  size: 13,
                                  weight: FontWeight.w600,
                                  color: RiderColors.muted)),
                          const Spacer(),
                          Text(
                              JobFormat.money(job.payout,
                                  currency: job.currency),
                              style: rMono(size: 24, weight: FontWeight.w800)),
                        ],
                      ),
                    ),
                    Obx(() {
                      final busy = controller.state.busy.value ||
                          controller.phase.value != OfferPhase.open;
                      return Row(
                        children: [
                          Expanded(
                              child: RiderPrimaryBtn(
                                  label: l10n.actionDecline,
                                  onPressed: busy ? null : controller.decline,
                                  ghost: true)),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: RiderPrimaryBtn(
                              label: l10n.actionAccept,
                              icon: PhosphorIconsBold.check,
                              loading: controller.phase.value ==
                                  OfferPhase.accepting,
                              onPressed: busy ||
                                      controller.blockedByCashCap ||
                                      controller.blockedByJobLimit
                                  ? null
                                  : controller.accept,
                              success: true,
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
