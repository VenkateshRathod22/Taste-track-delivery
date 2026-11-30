import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/rider_earnings.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../flow/widgets/job_format.dart';
import '../../flow/widgets/state_cards.dart';
import '../controllers/payouts_controller.dart';

/// Every payment the platform has sent the rider.
class PayoutsScreen extends GetView<PayoutsController> {
  const PayoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          children: [
            RiderPageHeader(
                leading: const BackBtn(), title: l10n.earnPayoutsTitle),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.load,
                color: RiderColors.primary,
                child: Obx(() {
                  final payouts = controller.payouts.toList();
                  if (payouts.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(top: 24),
                      children: [
                        if (controller.failed.value)
                          LoadErrorPage(onRetry: controller.load)
                        else if (controller.loading.value)
                          Padding(
                            padding: const EdgeInsets.all(40),
                            child: Center(
                                child: CircularProgressIndicator(
                                    color: RiderColors.primary)),
                          )
                        else
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: EmptyStateCard(
                                icon: PhosphorIconsRegular.receipt,
                                text: l10n.earnPayoutsEmpty),
                          ),
                      ],
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(top: 14, bottom: 16),
                    itemCount:
                        payouts.length + (controller.hasMore.value ? 1 : 0),
                    itemBuilder: (_, i) {
                      if (i == payouts.length) {
                        return Padding(
                          padding: const EdgeInsets.all(14),
                          child: Center(
                            child: controller.loading.value
                                ? SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2.4,
                                        color: RiderColors.primary))
                                : RiderPrimaryBtn(
                                    label: l10n.jobShowMore,
                                    icon: PhosphorIconsBold.caretDown,
                                    ghost: true,
                                    small: true,
                                    expand: false,
                                    onPressed: controller.loadMore),
                          ),
                        );
                      }
                      return _PayoutRow(payout: payouts[i]);
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PayoutRow extends StatelessWidget {
  const _PayoutRow({required this.payout});

  final RiderPayout payout;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final method = switch (payout.method) {
      'bank_transfer' || 'bank' => l10n.earnMethodBank,
      'wallet' || 'mobile_wallet' => l10n.earnMethodWallet,
      'cash' => l10n.earnMethodCash,
      _ => payout.methodLabel ?? l10n.earnMethodOther,
    };
    final detail = [
      if (payout.paidAt != null) JobFormat.date(payout.paidAt!),
      if (payout.periodFrom != null && payout.periodTo != null)
        l10n.earnPayoutPeriod(JobFormat.date(payout.periodFrom!),
            JobFormat.date(payout.periodTo!)),
      if ((payout.reference ?? '').isNotEmpty) JobFormat.ltr(payout.reference!),
    ].join(' · ');
    return RiderCard(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: payout.isPending
                  ? RiderColors.warningSoft
                  : RiderColors.successSoft,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Center(
              child: PhosphorIcon(
                  payout.isPending
                      ? PhosphorIconsFill.hourglassMedium
                      : PhosphorIconsFill.arrowUpRight,
                  size: 18,
                  color: payout.isPending
                      ? RiderColors.warning
                      : RiderColors.successText),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(method,
                          style: rText(size: 13.5, weight: FontWeight.w700)),
                    ),
                    if (payout.isPending) ...[
                      const SizedBox(width: 6),
                      RiderBadge(
                          label: l10n.earnPayoutPending,
                          variant: RiderBadgeVariant.warning),
                    ],
                  ],
                ),
                if (detail.isNotEmpty)
                  Text(detail,
                      style: rText(
                          size: 11.5,
                          weight: FontWeight.w500,
                          color: RiderColors.muted)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(JobFormat.money(payout.amount, currency: payout.currency),
              style: rMono(
                  size: 14,
                  weight: FontWeight.w700,
                  color: RiderColors.successText)),
        ],
      ),
    );
  }
}
