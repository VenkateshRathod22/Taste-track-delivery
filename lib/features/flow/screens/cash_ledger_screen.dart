import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/cash_ledger.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/cash_ledger_controller.dart';
import '../widgets/job_format.dart';
import '../widgets/state_cards.dart';
import '../../../core/navigation/app_nav.dart';

class CashLedgerScreen extends GetView<CashLedgerController> {
  const CashLedgerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          children: [
            RiderPageHeader(leading: const BackBtn(), title: l10n.cashTitle),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.load,
                color: RiderColors.primary,
                child: Obx(() {
                  final ledger = controller.ledger.value;
                  if (ledger == null) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(top: 24),
                      children: [
                        if (controller.failed.value)
                          LoadErrorPage(onRetry: controller.load)
                        else
                          Padding(
                              padding: const EdgeInsets.all(40),
                              child: Center(
                                  child: CircularProgressIndicator(
                                      color: RiderColors.primary))),
                      ],
                    );
                  }
                  return _ledger(context, l10n, ledger);
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ledger(
      BuildContext context, AppLocalizations l10n, CashLedger ledger) {
    String money(double v, {bool signed = false, int? decimals}) =>
        JobFormat.money(v,
            currency: ledger.currency, signed: signed, decimals: decimals);
    final overCap = ledger.hasCap && ledger.held >= ledger.cap;
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.extentAfter < 300 && !controller.moreFailed.value) {
          controller.loadMore();
        }
        return false;
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          RiderGradientBalanceCard(
            label: l10n.cashHolding,
            amount: money(ledger.held),
            watermarkIcon: PhosphorIconsFill.money,
          ),
          RiderCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                _total(l10n.cashTotalCollected, money(ledger.collected)),
                Container(
                    width: 1,
                    height: 30,
                    margin: const EdgeInsets.symmetric(horizontal: 14),
                    color: RiderColors.border),
                _total(l10n.cashTotalHandedIn, money(ledger.settled)),
              ],
            ),
          ),
          if (ledger.hasCap)
            RiderCard(
              padding: const EdgeInsets.all(14),
              borderColor: overCap ? RiderColors.danger : RiderColors.border,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    overCap
                        ? l10n.cashOverLimit
                        : l10n.cashLimit(money(ledger.cap, decimals: 0)),
                    style: rText(
                        size: 13,
                        weight: FontWeight.w700,
                        color: overCap ? RiderColors.danger : RiderColors.ink),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: (ledger.held / ledger.cap).clamp(0, 1).toDouble(),
                      minHeight: 6,
                      backgroundColor: RiderColors.field,
                      color: overCap ? RiderColors.danger : RiderColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: RiderPrimaryBtn(
              label: l10n.cashHowToSettle,
              icon: PhosphorIconsFill.info,
              ghost: true,
              onPressed: () => _showSettleHelp(context),
            ),
          ),
          RiderMLabel(l10n.cashActivity),
          if (ledger.entries.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Text(l10n.cashEmpty,
                  style: rText(
                      size: 13,
                      weight: FontWeight.w500,
                      color: RiderColors.muted)),
            )
          else
            for (final entry in ledger.entries)
              _LedgerRow(
                  entry: entry, amount: money(entry.amount, signed: true)),
          if (ledger.hasMore &&
              controller.moreFailed.value &&
              !controller.loadingMore.value)
            LoadErrorInline(
              title: l10n.loadErrorMore,
              margin: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              onRetry: controller.loadMore,
            )
          else if (ledger.hasMore)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: controller.loadingMore.value
                    ? SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.4, color: RiderColors.primary))
                    : RiderPrimaryBtn(
                        label: l10n.jobShowMore,
                        icon: PhosphorIconsBold.caretDown,
                        ghost: true,
                        small: true,
                        expand: false,
                        onPressed: controller.loadMore),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _total(String label, String value) => Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: rText(
                    size: 11,
                    weight: FontWeight.w500,
                    color: RiderColors.muted)),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child:
                  Text(value, style: rMono(size: 15, weight: FontWeight.w800)),
            ),
          ],
        ),
      );

  void _showSettleHelp(BuildContext context) {
    final l10n = context.l10n;
    final phone = controller.supportPhone;
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.fromLTRB(
            22, 22, 22, 22 + MediaQuery.paddingOf(context).bottom),
        decoration: BoxDecoration(
            color: RiderColors.surface,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.cashHowToSettle,
                style: rText(size: 17, weight: FontWeight.w800)),
            const SizedBox(height: 10),
            Text(l10n.brandCashSettleSteps,
                style:
                    rText(size: 13.5, weight: FontWeight.w500, height: 1.55)),
            if (phone != null && phone.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(l10n.cashSupportPhone(JobFormat.ltr(phone)),
                  style: rText(size: 13.5, weight: FontWeight.w700)),
            ],
            const SizedBox(height: 18),
            RiderPrimaryBtn(label: l10n.actionGotIt, onPressed: AppNav.back),
          ],
        ),
      ),
    );
  }
}

class _LedgerRow extends StatelessWidget {
  const _LedgerRow({required this.entry, required this.amount});

  final CashEntry entry;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final detail = [
      if (entry.at != null) JobFormat.dateTime(entry.at!),
      if ((entry.detail ?? '').isNotEmpty) entry.detail!,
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
              color: entry.collected
                  ? RiderColors.warningSoft
                  : RiderColors.successSoft,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Center(
              child: PhosphorIcon(
                entry.collected
                    ? PhosphorIconsFill.arrowDownLeft
                    : PhosphorIconsFill.bank,
                size: 18,
                color: entry.collected
                    ? RiderColors.warning
                    : RiderColors.successText,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.title,
                    style: rText(size: 13.5, weight: FontWeight.w700)),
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
          Text(
            amount,
            style: rMono(
              size: 14,
              weight: FontWeight.w700,
              color: entry.collected
                  ? RiderColors.warning
                  : RiderColors.successText,
            ),
          ),
        ],
      ),
    );
  }
}
