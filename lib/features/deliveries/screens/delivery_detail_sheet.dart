import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../flow/widgets/job_format.dart';
import '../../../core/navigation/app_nav.dart';

/// A finished delivery: when, where, what and what it paid.
class DeliveryDetailSheet extends StatelessWidget {
  const DeliveryDetailSheet({super.key, required this.job});

  final RiderJob job;

  static Future<void> show(RiderJob job) => Get.bottomSheet(
        DeliveryDetailSheet(job: job),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rows = <(String, String)>[
      if (job.assignedAt != null)
        (l10n.histAssignedAt, JobFormat.dateTime(job.assignedAt!)),
      if (job.pickedUpAt != null)
        (l10n.histPickedUpAt, JobFormat.dateTime(job.pickedUpAt!)),
      if (job.deliveredAt != null)
        (l10n.histDeliveredOn, JobFormat.dateTime(job.deliveredAt!)),
      if (job.isCancelled && job.cancelledAt != null)
        (l10n.histCancelledAt, JobFormat.dateTime(job.cancelledAt!)),
      if (job.isDelivered)
        (
          l10n.jobPayoutLabel,
          JobFormat.money(job.payout, currency: job.currency)
        ),
      if (job.isCod && job.isDelivered)
        (
          l10n.histCashCollected,
          JobFormat.money(job.collectAmount ?? 0, currency: job.currency)
        )
      else
        (l10n.histPayment, job.paymentLabel ?? l10n.badgePrepaid),
      if (job.pickupName != null) (l10n.histPickup, job.pickupName!),
      if (job.dropName != null || job.dropSummary != null)
        (
          l10n.histDropoff,
          [
            if (job.dropName != null) job.dropName!,
            if (job.dropSummary != null) job.dropSummary!,
          ].join(' · ')
        ),
      if (job.distanceKm != null)
        (l10n.histDistance, JobFormat.distance(job.distanceKm!)),
      if (job.itemCount > 0) (l10n.flowItems, l10n.itemCount(job.itemCount)),
    ];

    return Container(
      constraints:
          BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.85),
      padding: EdgeInsets.fromLTRB(
          22, 20, 22, 20 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: RiderColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(JobFormat.orderNumber(job.number),
                      style: rText(size: 17, weight: FontWeight.w800)),
                ),
                if (job.isDelivered)
                  RiderBadge(
                      label: l10n.badgeDelivered,
                      variant: RiderBadgeVariant.success)
                else
                  RiderBadge(
                      label: job.wasReturned
                          ? l10n.histReturnedBadge
                          : l10n.jobCancelledBadge,
                      variant: RiderBadgeVariant.warning),
              ],
            ),
            const SizedBox(height: 14),
            for (final (label, value) in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 120,
                      child: Text(label,
                          style: rText(
                              size: 12.5,
                              weight: FontWeight.w500,
                              color: RiderColors.muted)),
                    ),
                    Expanded(
                      child: Text(value,
                          style: rText(size: 13.5, weight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            if (job.proofUrl != null) ...[
              const SizedBox(height: 8),
              Text(l10n.histProofPhoto,
                  style: rText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: RiderColors.muted)),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(job.proofUrl!,
                    height: 160,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink()),
              ),
            ],
            if (job.items.isNotEmpty) ...[
              Divider(height: 24, color: RiderColors.border),
              for (final item in job.items)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      SizedBox(
                          width: 36,
                          child: Text(JobFormat.qty(item.qty),
                              style: rMono(size: 13, weight: FontWeight.w700))),
                      Expanded(
                          child: Text(item.title,
                              style: rText(size: 13, weight: FontWeight.w600))),
                    ],
                  ),
                ),
            ],
            const SizedBox(height: 18),
            RiderPrimaryBtn(
                label: l10n.actionClose, ghost: true, onPressed: AppNav.back),
          ],
        ),
      ),
    );
  }
}
