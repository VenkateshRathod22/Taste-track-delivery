import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../flow/widgets/job_card.dart';
import '../../flow/widgets/job_format.dart';
import '../../flow/widgets/state_cards.dart';
import '../controllers/dashboard_controller.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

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
              child: _body(l10n),
            ),
          ),
        ));
  }

  Widget _body(AppLocalizations l10n) {
    final state = controller.state;
    final profile = state.profile.value;
    final earnings = state.earnings.value;
    final today = earnings.period('today');
    final online = profile?.isOnline ?? false;
    final suspended = profile?.isSuspended ?? false;
    final active = state.active.toList();
    final available = state.available.toList();
    final firstName = (profile?.name ?? '').split(' ').first;
    // Real numbers only once the server answered; a dash beats a fake zero.
    final hasMoney = state.earningsLoaded.value;
    String money(double v) => hasMoney
        ? JobFormat.money(v, currency: earnings.currency, decimals: 0)
        : '—';

    return ListView(
      padding: EdgeInsets.zero,
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        RiderPageHeader(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.dashboardGreeting,
                  style: rText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: RiderColors.muted)),
              Text(firstName.isEmpty ? l10n.brandAppTitle : firstName,
                  style: rText(size: 18, weight: FontWeight.w800)),
            ],
          ),
        ),
        if (profile == null && state.profileError.value)
          LoadErrorInline(
            margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            onRetry: controller.reload,
          )
        else if (suspended)
          RiderCard(
            margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            padding: const EdgeInsets.all(13),
            borderColor: RiderColors.danger,
            child: Row(
              children: [
                PhosphorIcon(PhosphorIconsFill.prohibit,
                    size: 20, color: RiderColors.danger),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(l10n.dashboardSuspended,
                        style: rText(
                            size: 13, weight: FontWeight.w600, height: 1.4))),
              ],
            ),
          )
        else
          RiderOnlineBar(online: online, onToggle: controller.toggleOnline),
        if (!online && state.offlineNotice.value != null)
          _offlineNotice(l10n, state.offlineNotice.value!),
        if (online && state.atJobLimit)
          _note(PhosphorIconsFill.stack,
              l10n.dashAtJobLimit(state.maxActiveJobs), RiderColors.warning),
        if (online && (profile?.cashCapReached ?? false))
          _note(PhosphorIconsFill.wallet, l10n.dashCashCapBanner,
              RiderColors.warning),
        // Location matters while dispatchable or mid-delivery.
        if (online || state.carrying.isNotEmpty) const RiderLocationBanner(),
        // Without the battery exemption Android may stop the app (and its
        // job alerts) with the screen off.
        if (online && controller.batteryRisk.value) _batteryNotice(l10n),
        if (!online && state.carrying.isNotEmpty)
          RiderCard(
            margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            padding: const EdgeInsets.all(12),
            borderColor: RiderColors.warning,
            child: Row(
              children: [
                PhosphorIcon(PhosphorIconsFill.info,
                    size: 18, color: RiderColors.warning),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(l10n.dashOfflineStillDelivering,
                      style: rText(
                          size: 12.5, weight: FontWeight.w600, height: 1.4)),
                ),
              ],
            ),
          ),
        RiderTodayStrip(cells: [
          (
            hasMoney ? JobFormat.number(today.deliveries) : '—',
            l10n.statDeliveriesToday,
            false
          ),
          (money(today.earned), l10n.statEarnedToday, true),
          (money(earnings.period('week').earned), l10n.statThisWeek, true),
          (
            hasMoney || state.cash.value != null
                ? JobFormat.money(state.cashHeld,
                    currency: earnings.currency, decimals: 0)
                : '—',
            l10n.statCashHeld,
            true
          ),
        ]),
        if (!hasMoney && state.earningsError.value)
          LoadErrorInline(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            title: l10n.dashEarningsFailed,
            onRetry: controller.state.refreshEarnings,
          ),
        if (active.isNotEmpty) ...[
          RiderSectionTitle(
            title: active.length > 1
                ? l10n.dashActiveCount(active.length)
                : l10n.dashboardActive,
            action: active.length > 1 ? l10n.dashboardRoute : null,
            onAction: active.length > 1 ? controller.openRoute : null,
          ),
          for (final job in active)
            JobCard(
              job: job,
              highlighted: true,
              primaryLabel: l10n.actionContinueDelivery,
              primaryIcon: PhosphorIconsFill.navigationArrow,
              onPrimary: () => controller.openActive(job),
              onTap: () => controller.openActive(job),
            ),
        ] else if (state.activeError.value) ...[
          RiderSectionTitle(title: l10n.dashboardActive),
          LoadErrorInline(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            onRetry: controller.retryJobs,
          ),
        ],
        if (!suspended) ...[
          RiderSectionTitle(title: l10n.dashboardAvailable),
          if (!online)
            EmptyStateCard(
                icon: PhosphorIconsRegular.moonStars,
                text: l10n.dashOfflineEmpty)
          else if (available.isEmpty && state.availableError.value)
            LoadErrorInline(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              title: l10n.dashRequestsFailed,
              onRetry: controller.retryJobs,
            )
          else if (available.isEmpty)
            EmptyStateCard(
                icon: PhosphorIconsRegular.mapPinArea,
                text: l10n.dashboardNoRequests)
          else
            for (final job in available)
              JobCard(
                job: job,
                warning: state.atJobLimit
                    ? l10n.jobMaxActive(state.maxActiveJobs)
                    : controller.overCashCap(job)
                        ? l10n.jobCashCapReached
                        : null,
                onDecline: () => controller.decline(job),
                onPrimary: () => controller.viewRequest(job),
                onTap: () => controller.viewRequest(job),
              ),
        ],
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _note(IconData icon, String text, Color tone) => RiderCard(
        margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        padding: const EdgeInsets.all(12),
        borderColor: tone,
        child: Row(
          children: [
            PhosphorIcon(icon, size: 18, color: tone),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text,
                  style:
                      rText(size: 12.5, weight: FontWeight.w600, height: 1.4)),
            ),
          ],
        ),
      );

  Widget _batteryNotice(AppLocalizations l10n) => RiderCard(
        margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        padding: const EdgeInsets.all(12),
        borderColor: RiderColors.warning,
        child: Row(
          children: [
            PhosphorIcon(PhosphorIconsFill.batteryWarning,
                size: 18, color: RiderColors.warning),
            const SizedBox(width: 10),
            Expanded(
              child: Text(l10n.dashBatteryRisk,
                  style:
                      rText(size: 12.5, weight: FontWeight.w600, height: 1.4)),
            ),
            const SizedBox(width: 8),
            RiderPrimaryBtn(
                label: l10n.dashBatteryFix,
                small: true,
                expand: false,
                onPressed: controller.fixBattery),
          ],
        ),
      );

  /// "You were taken offline" — why, and a way back.
  Widget _offlineNotice(AppLocalizations l10n, RiderOfflineReason reason) {
    final ttl = controller.state.profile.value?.onlineTtlMinutes ?? 15;
    return RiderCard(
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      padding: const EdgeInsets.all(14),
      borderColor: RiderColors.danger,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              PhosphorIcon(PhosphorIconsFill.wifiSlash,
                  size: 20, color: RiderColors.danger),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l10n.offlineTakenTitle,
                    style: rText(size: 14, weight: FontWeight.w800)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
              reason == RiderOfflineReason.forced
                  ? l10n.offlineForcedBody
                  : l10n.offlineInactiveBody(ttl),
              style: rText(
                  size: 12.5,
                  weight: FontWeight.w500,
                  color: RiderColors.muted,
                  height: 1.4)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: RiderPrimaryBtn(
                    label: l10n.offlineDismiss,
                    ghost: true,
                    small: true,
                    onPressed: controller.dismissOfflineNotice),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: RiderPrimaryBtn(
                    label: l10n.offlineGoOnlineAgain,
                    icon: PhosphorIconsFill.lightning,
                    small: true,
                    loading: controller.state.busy.value,
                    onPressed: controller.goOnlineAgain),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
