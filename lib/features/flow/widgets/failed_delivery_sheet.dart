import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import 'issue_sheet.dart';
import 'job_format.dart';

/// "Couldn't deliver": why the order can't be handed over. No-show and
/// unreachable only once the rider has arrived and waited (the server checks
/// too); refused / address / unsafe at any time.
class FailedDeliverySheet extends StatefulWidget {
  const FailedDeliverySheet({super.key, required this.job});

  final RiderJob job;

  static Future<IssueResult?> show(RiderJob job) =>
      Get.bottomSheet<IssueResult>(
        FailedDeliverySheet(job: job),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      );

  static String reasonLabel(AppLocalizations l10n, String reason) =>
      switch (reason) {
        FailedDeliveryReasons.customerNoShow => l10n.failedNoShow,
        FailedDeliveryReasons.customerUnreachable => l10n.failedUnreachable,
        FailedDeliveryReasons.customerRefused => l10n.failedRefused,
        FailedDeliveryReasons.wrongAddress => l10n.failedWrongAddress,
        FailedDeliveryReasons.unsafeLocation => l10n.failedUnsafe,
        _ => l10n.issueOther,
      };

  /// Why [reason] can't be picked yet, or null when it can.
  static String? unavailableBecause(
      AppLocalizations l10n, RiderJob job, String reason, DateTime now) {
    if (!FailedDeliveryReasons.needWait.contains(reason)) return null;
    if (job.arrivedAtDropoffAt == null) return l10n.failedArriveFirst;
    if (job.waitOverAt(now)) return null;
    final ends = job.waitEndsAt ??
        job.arrivedAtDropoffAt!
            .add(Duration(minutes: job.doorstepWaitMinutes ?? 5));
    return l10n.failedAfterWait(JobFormat.time(ends));
  }

  @override
  State<FailedDeliverySheet> createState() => _FailedDeliverySheetState();
}

class _FailedDeliverySheetState extends State<FailedDeliverySheet> {
  final _note = TextEditingController();
  String? _reason;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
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
              Text(l10n.failedTitle,
                  style: rText(size: 17, weight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(l10n.failedSubtitle,
                  style: rText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: RiderColors.muted,
                      height: 1.4)),
              const SizedBox(height: 12),
              for (final reason in FailedDeliveryReasons.all)
                _option(
                    l10n,
                    reason,
                    FailedDeliverySheet.unavailableBecause(
                        l10n, widget.job, reason, now)),
              const SizedBox(height: 4),
              TextField(
                controller: _note,
                maxLines: 3,
                minLines: 2,
                maxLength: 500,
                style: rText(size: 13.5, weight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: l10n.failedNoteHint,
                  hintStyle: rText(
                      size: 13,
                      weight: FontWeight.w500,
                      color: RiderColors.muted),
                  filled: true,
                  fillColor: RiderColors.field,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 8),
              RiderPrimaryBtn(
                label: l10n.failedSend,
                icon: PhosphorIconsBold.arrowUUpLeft,
                onPressed: _reason == null
                    ? null
                    : () {
                        final note = _note.text.trim();
                        AppNav.pop(
                            IssueResult(_reason!, note.isEmpty ? null : note));
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _option(AppLocalizations l10n, String reason, String? blocked) {
    final selected = _reason == reason;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? RiderColors.primarySoft : RiderColors.field,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap:
              blocked != null ? null : () => setState(() => _reason = reason),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(FailedDeliverySheet.reasonLabel(l10n, reason),
                          style: rText(
                              size: 13.5,
                              weight: FontWeight.w600,
                              color: blocked != null
                                  ? RiderColors.muted
                                  : RiderColors.ink)),
                      if (blocked != null)
                        Text(blocked,
                            style: rText(
                                size: 11.5,
                                weight: FontWeight.w500,
                                color: RiderColors.muted)),
                    ],
                  ),
                ),
                PhosphorIcon(
                  blocked != null
                      ? PhosphorIconsRegular.hourglassMedium
                      : selected
                          ? PhosphorIconsFill.checkCircle
                          : PhosphorIconsRegular.circle,
                  size: 18,
                  color: selected ? RiderColors.primary : RiderColors.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
