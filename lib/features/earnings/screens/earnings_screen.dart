import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../flow/widgets/job_format.dart';
import '../controllers/earnings_controller.dart';

class EarningsScreen extends GetView<EarningsController> {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(() => AnnotatedRegion<SystemUiOverlayStyle>(
          value: RiderColors.overlay,
          child: Scaffold(
            backgroundColor: RiderColors.page,
            body: RefreshIndicator(
              onRefresh: controller.reload,
              color: RiderColors.primary,
              child: _body(context, l10n),
            ),
          ),
        ));
  }

  Widget _body(BuildContext context, AppLocalizations l10n) {
    if (!controller.loaded) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          RiderPageHeader(title: l10n.navEarnings),
          const SizedBox(height: 24),
          if (controller.failed)
            LoadErrorPage(onRetry: controller.reload)
          else
            Padding(
              padding: const EdgeInsets.all(40),
              child: Center(
                  child: CircularProgressIndicator(color: RiderColors.primary)),
            ),
        ],
      );
    }

    final earnings = controller.earnings;
    final period = controller.selected;
    String money(double v) => JobFormat.money(v, currency: earnings.currency);
    final owesPlatform = earnings.net < 0;
    final caret = context.isRtl
        ? PhosphorIconsRegular.caretLeft
        : PhosphorIconsRegular.caretRight;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        RiderPageHeader(title: l10n.navEarnings),
        const SizedBox(height: 12),
        RiderSegTabs(
          labels: [l10n.tabToday, l10n.periodWeek, l10n.periodMonth],
          selected: controller.period.value,
          onSelected: (i) => controller.period.value = i,
        ),
        RiderGradientBalanceCard(
            label: l10n.earningsPeriodTotal, amount: money(period.earned)),
        if (controller.failed)
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 22, 8),
            child: Text(l10n.earnStale,
                style: rText(
                    size: 12,
                    weight: FontWeight.w500,
                    color: RiderColors.muted)),
          ),
        RiderCard(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _stat(l10n.statDeliveries, JobFormat.number(period.deliveries)),
              Container(
                  width: 1,
                  height: 30,
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  color: RiderColors.border),
              _stat(
                l10n.earningsPerDelivery,
                period.deliveries == 0
                    ? '—'
                    : money(period.earned / period.deliveries),
              ),
            ],
          ),
        ),
        RiderMLabel(l10n.earningsReconciliation),
        RiderCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _row(l10n.earningsAllTime, money(earnings.total),
                  RiderColors.successText),
              Divider(height: 1, color: RiderColors.border),
              _row(l10n.earningsCashHeld, money(-earnings.cashHeld),
                  RiderColors.warning,
                  onTap: controller.openCashLedger, caret: caret),
              Divider(height: 1, color: RiderColors.border),
              _row(l10n.earnPaidOut, money(-earnings.paidOut), RiderColors.ink,
                  onTap: controller.openPayouts, caret: caret),
              if (earnings.pendingPayout > 0) ...[
                Divider(height: 1, color: RiderColors.border),
                _row(l10n.earnPendingPayout, money(earnings.pendingPayout),
                    RiderColors.muted,
                    onTap: controller.openPayouts, caret: caret),
              ],
              Container(
                color: RiderColors.field,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                          owesPlatform ? l10n.earnYouOwe : l10n.earningsNet,
                          style: rText(size: 13.5, weight: FontWeight.w800)),
                    ),
                    Text(money(earnings.net.abs()),
                        style: rMono(
                            size: 15,
                            weight: FontWeight.w700,
                            color: owesPlatform
                                ? RiderColors.danger
                                : RiderColors.success)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 8),
          child: Text(owesPlatform ? l10n.earnYouOweNote : l10n.earnNetNote,
              style: rText(
                  size: 12,
                  weight: FontWeight.w500,
                  color: RiderColors.muted,
                  height: 1.5)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: RiderPrimaryBtn(
            label: l10n.earnPayoutHistory,
            icon: PhosphorIconsFill.receipt,
            ghost: true,
            onPressed: controller.openPayouts,
          ),
        ),
      ],
    );
  }

  Widget _stat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: rText(
                  size: 11, weight: FontWeight.w500, color: RiderColors.muted)),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value, style: rMono(size: 16, weight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, Color color,
      {VoidCallback? onTap, IconData? caret}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            Expanded(
                child: Text(label,
                    style: rText(size: 13.5, weight: FontWeight.w600))),
            Text(value,
                style: rMono(size: 14, weight: FontWeight.w700, color: color)),
            if (onTap != null && caret != null) ...[
              const SizedBox(width: 6),
              PhosphorIcon(caret, size: 14, color: RiderColors.muted),
            ],
          ],
        ),
      ),
    );
  }
}
