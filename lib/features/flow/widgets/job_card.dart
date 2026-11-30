import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import 'job_format.dart';

/// A job in a list. Offers from the pool show only what the server shares
/// before accepting — store, areas, approximate distance and pay — while
/// accepted jobs show the full stops.
class JobCard extends StatelessWidget {
  const JobCard({
    super.key,
    required this.job,
    this.highlighted = false,
    this.onDecline,
    this.onPrimary,
    this.primaryLabel,
    this.primaryIcon,
    this.onTap,
    this.warning,
  });

  final RiderJob job;
  final bool highlighted;
  final VoidCallback? onDecline;
  final VoidCallback? onPrimary;
  final String? primaryLabel;
  final IconData? primaryIcon;
  final VoidCallback? onTap;

  /// A line shown above the buttons (e.g. why it can't be accepted).
  final String? warning;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final inProgress = job.isCollected;
    final distance =
        job.distanceKm != null ? JobFormat.distance(job.distanceKm!) : null;
    final dropName = job.isOffer
        ? l10n.jobDropArea
        : job.dropLabel != null && job.dropName != null
            ? '${job.dropName} · ${job.dropLabel}'
            : job.dropName ?? job.dropLabel ?? l10n.customerFallback;
    final dropDetail = job.dropSummary ?? '';
    final eta = job.isOffer
        ? (distance == null ? null : l10n.jobApproxDistance(distance))
        : job.etaMinutes != null
            ? l10n.jobEtaMinutes(job.etaMinutes!)
            : distance;

    return RiderCard(
      onTap: onTap,
      borderColor: highlighted ? RiderColors.primary : RiderColors.border,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (job.isCancelled)
                        RiderBadge(
                            label: l10n.jobCancelledBadge,
                            variant: RiderBadgeVariant.warning,
                            icon: PhosphorIconsBold.x)
                      else if (inProgress)
                        RiderBadge(
                            label: l10n.badgeOnTheWay,
                            variant: RiderBadgeVariant.primary,
                            icon: PhosphorIconsFill.moped)
                      else if (job.isDelivered)
                        RiderBadge(
                            label: l10n.badgeDelivered,
                            variant: RiderBadgeVariant.success,
                            icon: PhosphorIconsBold.check),
                      if (job.isCod)
                        RiderBadge(
                          label: l10n.badgeCollect(JobFormat.money(
                              job.collectAmount ?? 0,
                              currency: job.currency)),
                          variant: RiderBadgeVariant.cod,
                          icon: PhosphorIconsFill.money,
                        )
                      else
                        RiderBadge(
                            label: job.paymentLabel ?? l10n.badgePrepaid,
                            variant: RiderBadgeVariant.prepaid),
                      if (job.isParcel)
                        RiderBadge(
                            label: l10n.parcelBadge,
                            variant: RiderBadgeVariant.primary,
                            icon: PhosphorIconsFill.package)
                      else if (job.itemCount > 0)
                        RiderBadge(
                            label: l10n.itemCount(job.itemCount),
                            variant: RiderBadgeVariant.neutral),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(JobFormat.money(job.payout, currency: job.currency),
                        style: rMono(size: 17, weight: FontWeight.w700)),
                    Text(l10n.jobPayoutLabel,
                        style: rText(
                            size: 10,
                            weight: FontWeight.w500,
                            color: RiderColors.muted)),
                  ],
                ),
              ],
            ),
          ),
          Divider(height: 1, color: RiderColors.border),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (job.pickupName != null || job.isParcel)
                  RiderRouteStop(
                    name: job.pickupName ?? l10n.parcelSenderFallback,
                    address: job.pickupSummary ?? '',
                    isPickup: true,
                    showLine: true,
                  ),
                RiderRouteStop(
                  name: dropName,
                  address: dropDetail,
                  isPickup: false,
                  eta: eta,
                  showLine: false,
                ),
                if (job.isDelivered && job.deliveredAt != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 8),
                    child: Text(
                      l10n.histDeliveredAt(
                          JobFormat.dateTime(job.deliveredAt!)),
                      style: rText(
                          size: 11.5,
                          weight: FontWeight.w500,
                          color: RiderColors.muted),
                    ),
                  ),
              ],
            ),
          ),
          if (warning != null)
            Container(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: RiderColors.warningSoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  PhosphorIcon(PhosphorIconsFill.warning,
                      size: 14, color: RiderColors.warning),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(warning!,
                        style: rText(
                            size: 11.5,
                            weight: FontWeight.w600,
                            color: RiderColors.warningText)),
                  ),
                ],
              ),
            ),
          if (onDecline != null || onPrimary != null) ...[
            Divider(height: 1, color: RiderColors.border),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  if (onDecline != null)
                    RiderPrimaryBtn(
                        label: l10n.actionDecline,
                        onPressed: onDecline!,
                        ghost: true,
                        small: true,
                        expand: false),
                  if (onDecline != null && onPrimary != null)
                    const SizedBox(width: 10),
                  if (onPrimary != null)
                    Expanded(
                      child: RiderPrimaryBtn(
                        label: primaryLabel ?? l10n.actionViewRequest,
                        onPressed: onPrimary!,
                        small: true,
                        icon: primaryIcon,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
