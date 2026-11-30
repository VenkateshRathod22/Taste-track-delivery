import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/delivery_flow_controller.dart';
import '../widgets/failed_delivery_sheet.dart';
import '../widgets/job_format.dart';
import '../widgets/state_cards.dart';
import '../../../core/navigation/app_nav.dart';

/// The chat button with the customer's unread count on it.
class _ChatButton extends StatelessWidget {
  const _ChatButton(
      {required this.label, required this.unread, required this.onPressed});

  final String label;
  final int unread;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: unread > 0 ? context.l10n.chatUnreadBadge(unread) : null,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          RiderPrimaryBtn(
              label: label,
              icon: PhosphorIconsFill.chatCircleDots,
              small: true,
              ghost: true,
              onPressed: onPressed),
          if (unread > 0)
            PositionedDirectional(
              top: -6,
              end: -4,
              child: ExcludeSemantics(
                child: Container(
                  constraints: const BoxConstraints(minWidth: 20),
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: RiderColors.danger,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: RiderColors.surface, width: 2),
                  ),
                  child: Text(unread > 9 ? '9+' : '$unread',
                      style: rText(
                          size: 10.5,
                          weight: FontWeight.w800,
                          color: Colors.white)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class DeliveryFlowScreen extends GetView<DeliveryFlowController> {
  const DeliveryFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(() {
      final job = controller.job;
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: RiderColors.overlay,
        child: Scaffold(
          backgroundColor: RiderColors.page,
          body: job == null
              ? const Column(children: [RiderPageHeader(leading: BackBtn())])
              : _body(context, l10n, job),
        ),
      );
    });
  }

  Widget _body(BuildContext context, AppLocalizations l10n, RiderJob job) {
    final storeLeg = controller.atStoreLeg;
    final cancelled = job.isCancelled;
    final stageIndex = job.progressStep;
    final busy = controller.state.busy.value;

    final parcel = job.isParcel;
    final (String title, String button, IconData icon) = switch (job.stage) {
      RiderStage.assigned => (
          l10n.flowStageAssigned,
          parcel ? l10n.parcelActionHeadToPickup : l10n.flowActionHeadToStore,
          PhosphorIconsFill.navigationArrow
        ),
      RiderStage.toStore => (
          parcel ? l10n.parcelStageToPickup : l10n.flowStageToStore,
          l10n.flowActionPickedUp,
          PhosphorIconsFill.package
        ),
      RiderStage.pickedUp => (
          l10n.flowStagePickedUp,
          l10n.flowActionStartTrip,
          PhosphorIconsFill.moped
        ),
      RiderStage.toCustomer => (
          l10n.flowStageToCustomer,
          l10n.flowActionArrived,
          PhosphorIconsFill.flagCheckered
        ),
      RiderStage.atCustomer => (
          l10n.flowStageAtCustomer,
          l10n.flowActionHandOver,
          PhosphorIconsFill.handCoins
        ),
      RiderStage.returning => (
          parcel ? l10n.parcelStageReturning : l10n.flowStageReturning,
          parcel ? l10n.parcelActionReturned : l10n.flowActionReturned,
          PhosphorIconsFill.storefront
        ),
      RiderStage.delivered => (
          l10n.badgeDelivered,
          l10n.actionDone,
          PhosphorIconsBold.check
        ),
      RiderStage.cancelled => (
          job.wasRemovedBySupport
              ? l10n.jobRemovedTitle
              : job.wasReturned
                  ? l10n.flowReturnedTitle
                  : l10n.flowCancelledTitle,
          l10n.flowBackToHome,
          PhosphorIconsBold.house
        ),
    };

    final stopName = storeLeg
        ? job.pickupName ??
            (parcel ? l10n.parcelSenderFallback : l10n.flowStoreFallback)
        : [
            job.dropName ?? l10n.customerFallback,
            if (job.dropLabel != null) job.dropLabel!,
          ].join(' · ');
    final stopAddress = (storeLeg ? job.pickupSummary : job.dropSummary) ?? '';

    return Column(
      children: [
        RiderPageHeader(
          leading: const BackBtn(),
          title: JobFormat.orderNumber(job.number),
          trailing: Text(JobFormat.money(job.payout, currency: job.currency),
              style: rMono(size: 16, weight: FontWeight.w700)),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: controller.refreshJob,
            color: RiderColors.primary,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(top: 14, bottom: 24),
              children: [
                if (cancelled)
                  RiderCard(
                    padding: const EdgeInsets.all(14),
                    borderColor: RiderColors.danger,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PhosphorIcon(PhosphorIconsFill.xCircle,
                            size: 22, color: RiderColors.danger),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title,
                                  style: rText(
                                      size: 14.5, weight: FontWeight.w800)),
                              const SizedBox(height: 2),
                              Text(
                                  job.wasRemovedBySupport
                                      ? l10n.jobRemovedBody
                                      : job.wasReturned
                                          ? l10n.flowReturnedBody
                                          : l10n.flowCancelledBody,
                                  style: rText(
                                      size: 12.5,
                                      weight: FontWeight.w500,
                                      color: RiderColors.muted,
                                      height: 1.4)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                    child: Row(
                      children: [
                        for (var i = 0; i < 4; i++)
                          Expanded(
                            child: Container(
                              height: 5,
                              margin: EdgeInsetsDirectional.only(
                                  end: i < 3 ? 6 : 0),
                              decoration: BoxDecoration(
                                color: i < stageIndex
                                    ? RiderColors.success
                                    : i == stageIndex
                                        ? RiderColors.primary
                                        : RiderColors.field,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: Text(title,
                        style: rText(size: 20, weight: FontWeight.w800)),
                  ),
                ],
                if (!cancelled && job.stage != RiderStage.delivered)
                  const RiderLocationBanner(
                      margin: EdgeInsets.fromLTRB(20, 0, 20, 12)),
                if (!cancelled && job.awaitingPayment)
                  _notice(PhosphorIconsFill.warningOctagon, l10n.podUnpaid,
                      RiderColors.danger),
                if (!cancelled && job.stage == RiderStage.atCustomer)
                  _waitCard(l10n, job),
                if (!cancelled && job.stage == RiderStage.returning)
                  _returningCard(l10n, job),
                if (!cancelled)
                  RiderCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          storeLeg
                              ? l10n.flowPickupFromLabel
                              : l10n.flowDeliverToLabel,
                          style: rText(
                              size: 11.5,
                              weight: FontWeight.w700,
                              color: RiderColors.muted,
                              letterSpacing: 0.3),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: storeLeg
                                    ? RiderColors.primarySoft
                                    : RiderColors.field,
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: Center(
                                child: PhosphorIcon(
                                  storeLeg
                                      ? PhosphorIconsFill.storefront
                                      : PhosphorIconsFill.user,
                                  size: 22,
                                  color: storeLeg
                                      ? RiderColors.primary
                                      : RiderColors.muted,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(stopName,
                                      style: rText(
                                          size: 15, weight: FontWeight.w800)),
                                  if (stopAddress.isNotEmpty)
                                    Text(stopAddress,
                                        style: rText(
                                            size: 12.5,
                                            weight: FontWeight.w500,
                                            color: RiderColors.muted,
                                            height: 1.4)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                                child: RiderPrimaryBtn(
                                    label: l10n.flowDirections,
                                    icon: PhosphorIconsFill.navigationArrow,
                                    small: true,
                                    onPressed: controller.navigate)),
                            const SizedBox(width: 8),
                            Expanded(
                                child: RiderPrimaryBtn(
                                    label: l10n.flowCall,
                                    icon: PhosphorIconsFill.phone,
                                    small: true,
                                    ghost: true,
                                    onPressed: controller.call)),
                            // Parcels have no in-app chat (call the sender / receiver).
                            if (!job.isParcel) ...[
                              const SizedBox(width: 8),
                              Expanded(
                                  child: _ChatButton(
                                      label: l10n.chatButton,
                                      unread: controller.chatUnread.value,
                                      onPressed: controller.openChat)),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                if (!cancelled && job.stage == RiderStage.toStore)
                  RiderCard(
                    padding: const EdgeInsets.all(12),
                    borderColor: job.isReadyForPickup
                        ? RiderColors.success
                        : RiderColors.border,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            PhosphorIcon(
                              job.isReadyForPickup
                                  ? PhosphorIconsFill.checkCircle
                                  : PhosphorIconsRegular.hourglassMedium,
                              size: 18,
                              color: job.isReadyForPickup
                                  ? RiderColors.successText
                                  : RiderColors.warning,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                job.isReadyForPickup
                                    ? (job.readyAt != null
                                        ? l10n.flowReadySince(
                                            JobFormat.time(job.readyAt!))
                                        : l10n.flowStoreReady)
                                    : l10n.flowStorePreparing,
                                style: rText(size: 13, weight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                        if (job.atPickup) ...[
                          const SizedBox(height: 8),
                          Text(l10n.flowStoreKnowsYoureHere,
                              style: rText(
                                  size: 12,
                                  weight: FontWeight.w500,
                                  color: RiderColors.muted)),
                        ] else ...[
                          const SizedBox(height: 10),
                          RiderPrimaryBtn(
                            label: l10n.flowArrivedAtStore,
                            icon: PhosphorIconsFill.mapPin,
                            small: true,
                            ghost: true,
                            onPressed: busy ? null : controller.arrivedAtPickup,
                          ),
                        ],
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      RiderMetaChip(
                          label: l10n.itemCount(job.itemCount),
                          icon: PhosphorIconsRegular.package),
                      if (job.isCod)
                        RiderMetaChip(
                            label: l10n.badgeCollect(JobFormat.money(
                                job.collectAmount ?? 0,
                                currency: job.currency)),
                            icon: PhosphorIconsFill.money)
                      else
                        RiderMetaChip(
                            label: job.paymentLabel ?? l10n.badgePrepaid,
                            icon: PhosphorIconsFill.checkCircle,
                            prepaid: true),
                      if (job.distanceKm != null)
                        RiderMetaChip(
                            label: JobFormat.distance(job.distanceKm!),
                            icon: PhosphorIconsRegular.mapPinLine),
                      if (job.etaMinutes != null)
                        RiderMetaChip(
                            label: l10n.jobEtaMinutes(job.etaMinutes!),
                            icon: PhosphorIconsRegular.clock),
                      if (!storeLeg && (job.dropNotes ?? '').isNotEmpty)
                        RiderMetaChip(
                            label: job.dropNotes!,
                            icon: PhosphorIconsRegular.note),
                      if (!storeLeg)
                        for (final instruction in job.dropInstructions)
                          RiderMetaChip(
                              label: instruction,
                              icon: PhosphorIconsRegular.door),
                    ],
                  ),
                ),
                if (job.items.isNotEmpty) ...[
                  RiderMLabel(l10n.flowItems),
                  RiderCard(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: Column(
                      children: [
                        for (final item in job.items)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 7),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                    width: 36,
                                    child: Text(JobFormat.qty(item.qty),
                                        style: rMono(
                                            size: 13,
                                            weight: FontWeight.w700))),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(item.title,
                                          style: rText(
                                              size: 13.5,
                                              weight: FontWeight.w600)),
                                      if ((item.options ?? '').isNotEmpty)
                                        Text(item.options!,
                                            style: rText(
                                                size: 11.5,
                                                weight: FontWeight.w500,
                                                color: RiderColors.muted)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
                if (!cancelled &&
                    job.stage != RiderStage.delivered &&
                    job.stage != RiderStage.returning)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 4,
                      children: [
                        TextButton.icon(
                          onPressed: busy ? null : controller.reportProblem,
                          icon: PhosphorIcon(PhosphorIconsRegular.warningCircle,
                              size: 16, color: RiderColors.warning),
                          label: Text(l10n.flowProblem,
                              style: rText(
                                  size: 13,
                                  weight: FontWeight.w700,
                                  color: RiderColors.warning)),
                        ),
                        if (job.stage == RiderStage.toCustomer ||
                            job.stage == RiderStage.atCustomer)
                          TextButton.icon(
                            onPressed: busy ? null : controller.couldntDeliver,
                            icon: PhosphorIcon(
                                PhosphorIconsRegular.arrowUUpLeft,
                                size: 16,
                                color: RiderColors.danger),
                            label: Text(l10n.flowCouldntDeliver,
                                style: rText(
                                    size: 13,
                                    weight: FontWeight.w700,
                                    color: RiderColors.danger)),
                          ),
                        if (job.beforePickup)
                          TextButton.icon(
                            onPressed: busy ? null : controller.giveUp,
                            icon: PhosphorIcon(
                                PhosphorIconsRegular.arrowUUpLeft,
                                size: 16,
                                color: RiderColors.danger),
                            label: Text(l10n.flowGiveUp,
                                style: rText(
                                    size: 13,
                                    weight: FontWeight.w700,
                                    color: RiderColors.danger)),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        RiderStickyFooter(
          child: RiderPrimaryBtn(
            label: button,
            icon: icon,
            loading: busy,
            onPressed: cancelled
                ? controller.exitToDashboard
                : job.stage == RiderStage.delivered
                    ? AppNav.back
                    : controller.primary,
          ),
        ),
      ],
    );
  }

  Widget _notice(IconData icon, String text, Color tone) => RiderCard(
        padding: const EdgeInsets.all(12),
        borderColor: tone,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PhosphorIcon(icon, size: 18, color: tone),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text,
                  style: rText(size: 13, weight: FontWeight.w600, height: 1.4)),
            ),
          ],
        ),
      );

  /// At the door: how long the rider has waited, and when they may give up
  /// on an absent customer.
  Widget _waitCard(AppLocalizations l10n, RiderJob job) => Obx(() {
        final waited = controller.waited;
        final over = job.waitOverAt(controller.now.value);
        final mm = waited.inMinutes.toString().padLeft(2, '0');
        final ss = (waited.inSeconds % 60).toString().padLeft(2, '0');
        return RiderCard(
          padding: const EdgeInsets.all(14),
          borderColor: over ? RiderColors.warning : RiderColors.primary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  PhosphorIcon(PhosphorIconsRegular.timer,
                      size: 20, color: RiderColors.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(l10n.flowWaitingFor(JobFormat.ltr('$mm:$ss')),
                        style: rText(size: 14, weight: FontWeight.w800)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                  over
                      ? l10n.flowWaitOver
                      : l10n.flowWaitHint(job.doorstepWaitMinutes ?? 5),
                  style: rText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: RiderColors.muted,
                      height: 1.4)),
            ],
          ),
        );
      });

  /// After a failed attempt: take the order back, then confirm.
  Widget _returningCard(AppLocalizations l10n, RiderJob job) => RiderCard(
        padding: const EdgeInsets.all(14),
        borderColor: RiderColors.warning,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PhosphorIcon(PhosphorIconsFill.arrowUUpLeft,
                    size: 20, color: RiderColors.warning),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(l10n.flowStageReturning,
                      style: rText(size: 14, weight: FontWeight.w800)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (job.deliveryFailureReason != null)
              Text(
                  l10n.flowFailedReason(FailedDeliverySheet.reasonLabel(
                      l10n, job.deliveryFailureReason!)),
                  style: rText(size: 12.5, weight: FontWeight.w700)),
            Text(
                l10n.flowReturningBody(
                    job.pickupName ?? l10n.flowStoreFallback),
                style: rText(
                    size: 12.5,
                    weight: FontWeight.w500,
                    color: RiderColors.muted,
                    height: 1.4)),
            if (job.isCod) ...[
              const SizedBox(height: 6),
              Text(l10n.flowNoCashToCollect,
                  style: rText(
                      size: 12.5,
                      weight: FontWeight.w700,
                      color: RiderColors.codText)),
            ],
          ],
        ),
      );
}
