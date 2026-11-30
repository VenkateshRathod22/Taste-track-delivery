import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/data/rider_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../../core/navigation/app_nav.dart';

class IssueResult {
  const IssueResult(this.reason, this.note);

  final String reason;
  final String? note;
}

/// "Problem?" on a job: one reason from the server's list plus an optional
/// note.
class IssueSheet extends StatefulWidget {
  const IssueSheet({super.key, this.giveUp = false});

  /// Asking why the rider is handing the job back rather than reporting.
  final bool giveUp;

  static Future<IssueResult?> show({bool giveUp = false}) =>
      Get.bottomSheet<IssueResult>(
        IssueSheet(giveUp: giveUp),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      );

  static String reasonLabel(AppLocalizations l10n, String reason) =>
      switch (reason) {
        'customer_unreachable' => l10n.issueCustomerUnreachable,
        'wrong_address' => l10n.issueWrongAddress,
        'store_closed' => l10n.issueStoreClosed,
        'order_not_ready_long' => l10n.issueNotReadyLong,
        'vehicle_problem' => l10n.issueVehicleProblem,
        _ => l10n.issueOther,
      };

  @override
  State<IssueSheet> createState() => _IssueSheetState();
}

class _IssueSheetState extends State<IssueSheet> {
  final _note = TextEditingController();
  String? _reason;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    final reason = _reason;
    if (reason == null) return;
    final note = _note.text.trim();
    if (reason == 'other' && note.isEmpty) {
      return;
    }
    AppNav.pop(IssueResult(reason, note.isEmpty ? null : note));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final needsNote = _reason == 'other' && _note.text.trim().isEmpty;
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
              Text(widget.giveUp ? l10n.issueGiveUpTitle : l10n.issueTitle,
                  style: rText(size: 17, weight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(
                  widget.giveUp ? l10n.issueGiveUpSubtitle : l10n.issueSubtitle,
                  style: rText(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: RiderColors.muted,
                      height: 1.4)),
              const SizedBox(height: 12),
              for (final reason in RiderRepository.issueReasons)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Material(
                    color: _reason == reason
                        ? RiderColors.primarySoft
                        : RiderColors.field,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => setState(() => _reason = reason),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(IssueSheet.reasonLabel(l10n, reason),
                                  style: rText(
                                      size: 13.5, weight: FontWeight.w600)),
                            ),
                            PhosphorIcon(
                              _reason == reason
                                  ? PhosphorIconsFill.checkCircle
                                  : PhosphorIconsRegular.circle,
                              size: 18,
                              color: _reason == reason
                                  ? RiderColors.primary
                                  : RiderColors.muted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 4),
              TextField(
                controller: _note,
                maxLines: 3,
                minLines: 2,
                maxLength: 500,
                onChanged: (_) => setState(() {}),
                style: rText(size: 13.5, weight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: _reason == 'other'
                      ? l10n.issueNoteRequired
                      : l10n.issueNoteHint,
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
                label: widget.giveUp ? l10n.flowGiveUp : l10n.issueSend,
                icon: widget.giveUp
                    ? PhosphorIconsBold.arrowUUpLeft
                    : PhosphorIconsFill.paperPlaneTilt,
                onPressed: _reason == null || needsNote ? null : _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
