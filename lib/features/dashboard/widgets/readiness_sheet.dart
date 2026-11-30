import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/device/device_readiness.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../../core/navigation/app_nav.dart';

/// "Before you go online": what the phone still needs to allow, each with
/// the one action that fixes it (OS prompt or settings). Re-checks when the
/// rider comes back from Settings. Resolves to true when the rider taps
/// "Go online" — only possible once every required item is ok.
class ReadinessSheet extends StatefulWidget {
  const ReadinessSheet(
      {super.key, required this.readiness, required this.initial});

  final DeviceReadiness readiness;
  final ReadinessReport initial;

  static Future<bool> show(
      DeviceReadiness readiness, ReadinessReport initial) async {
    final result = await Get.bottomSheet<bool>(
      ReadinessSheet(readiness: readiness, initial: initial),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
    return result ?? false;
  }

  @override
  State<ReadinessSheet> createState() => _ReadinessSheetState();
}

class _ReadinessSheetState extends State<ReadinessSheet> {
  late ReadinessReport _report = widget.initial;
  late final AppLifecycleListener _lifecycle;
  ReadinessItem? _fixing;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _recheck);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _recheck() async {
    final next = await widget.readiness.check();
    if (mounted) setState(() => _report = next);
  }

  Future<void> _fix(ReadinessCheck check) async {
    setState(() => _fixing = check.item);
    await widget.readiness.fix(check);
    await _recheck();
    if (mounted) setState(() => _fixing = null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canGo = _report.canGoOnline;
    return Container(
      constraints:
          BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: RiderColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.readyTitle,
                style: rText(size: 18, weight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(l10n.readySubtitle,
                style: rText(
                    size: 13,
                    weight: FontWeight.w500,
                    color: RiderColors.muted,
                    height: 1.4)),
            const SizedBox(height: 14),
            for (final check in _report.checks) _row(l10n, check),
            const SizedBox(height: 12),
            RiderPrimaryBtn(
              label: !_report.allOk && canGo
                  ? l10n.readyGoOnlineAnyway
                  : l10n.readyGoOnline,
              icon: PhosphorIconsFill.lightning,
              onPressed: canGo ? () => AppNav.pop(true) : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(AppLocalizations l10n, ReadinessCheck check) {
    final (IconData icon, String title, String body) = switch (check.item) {
      ReadinessItem.notifications => (
          PhosphorIconsFill.bellRinging,
          l10n.readyNotifTitle,
          l10n.readyNotifBody
        ),
      ReadinessItem.location => (
          PhosphorIconsFill.mapPin,
          l10n.readyLocationTitle,
          check.state == ReadinessState.serviceOff
              ? l10n.readyLocationServiceBody
              : l10n.readyLocationBody
        ),
      ReadinessItem.backgroundLocation => (
          PhosphorIconsFill.lockKey,
          l10n.readyBackgroundTitle,
          l10n.readyBackgroundBody
        ),
      ReadinessItem.battery => (
          PhosphorIconsFill.batteryCharging,
          l10n.readyBatteryTitle,
          l10n.readyBatteryStrongBody
        ),
      ReadinessItem.jobAlerts => (
          PhosphorIconsFill.speakerSlash,
          l10n.readyJobAlertsTitle,
          check.state == ReadinessState.blocked
              ? l10n.readyJobAlertsBlockedBody
              : l10n.readyJobAlertsMutedBody
        ),
      ReadinessItem.fullScreen => (
          PhosphorIconsFill.deviceMobile,
          l10n.readyFullScreenTitle,
          l10n.readyFullScreenBody
        ),
    };
    final action = switch (check.state) {
      ReadinessState.ok => null,
      ReadinessState.missing => l10n.readyAllow,
      ReadinessState.blocked => l10n.locOpenSettings,
      ReadinessState.serviceOff => l10n.locTurnOn,
    };
    final tone = check.ok
        ? RiderColors.success
        : check.critical
            ? RiderColors.danger
            : RiderColors.warning;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: RiderColors.page,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: check.ok ? RiderColors.border : tone),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(check.ok ? PhosphorIconsFill.checkCircle : icon,
              size: 22, color: tone),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(title,
                          style: rText(size: 14, weight: FontWeight.w800)),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      check.ok
                          ? l10n.readyDone
                          : check.critical
                              ? l10n.readyRequired
                              : check.strong
                                  ? l10n.readyStronglyRecommended
                                  : l10n.readyRecommended,
                      style:
                          rText(size: 11, weight: FontWeight.w700, color: tone),
                    ),
                  ],
                ),
                if (!check.ok) ...[
                  const SizedBox(height: 2),
                  Text(body,
                      style: rText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: RiderColors.muted,
                          height: 1.4)),
                ],
              ],
            ),
          ),
          if (action != null) ...[
            const SizedBox(width: 8),
            RiderPrimaryBtn(
              label: action,
              small: true,
              expand: false,
              loading: _fixing == check.item,
              onPressed: _fixing == null ? () => _fix(check) : null,
            ),
          ],
        ],
      ),
    );
  }
}
