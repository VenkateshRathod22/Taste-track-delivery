import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/session/session_service.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';

/// Maps Arabic-Indic (٠١٢…) and Eastern Arabic-Indic (۰۱۲…) digits to ASCII
/// so numbers typed on an Arabic keyboard still validate and send.
String normalizeDigits(String input) {
  final out = StringBuffer();
  for (final rune in input.runes) {
    if (rune >= 0x0660 && rune <= 0x0669) {
      out.writeCharCode(0x30 + rune - 0x0660);
    } else if (rune >= 0x06F0 && rune <= 0x06F9) {
      out.writeCharCode(0x30 + rune - 0x06F0);
    } else {
      out.writeCharCode(rune);
    }
  }
  return out.toString();
}

/// Keeps only digits (any script, stored as ASCII) and, optionally, spaces.
class DigitsFormatter extends TextInputFormatter {
  const DigitsFormatter({this.allowSpaces = false});

  final bool allowSpaces;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final pattern = allowSpaces ? RegExp(r'[^0-9 ]') : RegExp(r'[^0-9]');
    final text = normalizeDigits(newValue.text).replaceAll(pattern, '');
    if (text == newValue.text) return newValue;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Converts other-script digits to ASCII but leaves everything else alone —
/// for IBANs, plates and licence numbers.
class AsciiDigitsFormatter extends TextInputFormatter {
  const AsciiDigitsFormatter();

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = normalizeDigits(newValue.text);
    if (text == newValue.text) return newValue;
    return newValue.copyWith(text: text);
  }
}

final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');
bool isValidEmail(String value) => _emailPattern.hasMatch(value.trim());

/// Text field in the onboarding style, with the limits and direction the
/// shared input doesn't expose.
class OnbInput extends StatelessWidget {
  const OnbInput({
    super.key,
    this.controller,
    this.value,
    this.hint,
    this.mono = false,
    this.readOnly = false,
    this.ltr = false,
    this.maxLength,
    this.keyboardType,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.autofillHints,
    this.onTap,
    this.onChanged,
    this.suffix,
    this.errorText,
  });

  final TextEditingController? controller;

  /// Shown when there is no [controller] — for read-only values.
  final String? value;
  final String? hint;
  final bool mono;
  final bool readOnly;

  /// Numbers, plates, IBANs and emails read left to right in every language.
  final bool ltr;
  final int? maxLength;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final Widget? suffix;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );
    final isRtl = context.isRtl;
    return TextField(
      controller: controller ??
          (value != null ? TextEditingController(text: value) : null),
      readOnly: readOnly || onTap != null,
      onTap: onTap,
      onChanged: onChanged,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization,
      textInputAction: textInputAction ?? TextInputAction.next,
      autofillHints: autofillHints,
      maxLength: maxLength,
      autocorrect: !ltr,
      enableSuggestions: !ltr,
      textDirection: ltr ? TextDirection.ltr : null,
      // Keep LTR values on the reading edge of the form in Arabic.
      textAlign: ltr && isRtl ? TextAlign.end : TextAlign.start,
      style: mono
          ? rMono(size: 14, weight: FontWeight.w600)
          : rText(size: 14, weight: FontWeight.w600),
      decoration: InputDecoration(
        hintText: hint,
        hintTextDirection: ltr && !isRtl ? TextDirection.ltr : null,
        hintStyle:
            rText(size: 14, weight: FontWeight.w500, color: RiderColors.muted),
        counterText: '',
        errorText: errorText,
        errorStyle: rText(
            size: 11.5, weight: FontWeight.w600, color: RiderColors.danger),
        errorMaxLines: 2,
        suffixIcon: suffix,
        filled: true,
        fillColor: readOnly ? RiderColors.field : RiderColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        border: border(RiderColors.border),
        enabledBorder: border(RiderColors.border),
        focusedBorder: border(RiderColors.primary, 1.5),
        errorBorder: border(RiderColors.danger),
        focusedErrorBorder: border(RiderColors.danger, 1.5),
      ),
    );
  }
}

/// A tappable field that opens a picker (zone, date) instead of a keyboard.
class OnbPickerField extends StatelessWidget {
  const OnbPickerField({
    super.key,
    required this.value,
    required this.hint,
    required this.onTap,
    this.icon = PhosphorIconsRegular.caretDown,
    this.loading = false,
    this.errorText,
  });

  final String? value;
  final String hint;
  final VoidCallback? onTap;
  final IconData icon;
  final bool loading;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final hasValue = value != null && value!.isNotEmpty;
    final hasError = errorText != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: RiderColors.surface,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: hasError ? RiderColors.danger : RiderColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hasValue ? value! : hint,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: rText(
                          size: 14,
                          weight: hasValue ? FontWeight.w600 : FontWeight.w500,
                          color:
                              hasValue ? RiderColors.ink : RiderColors.muted),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (loading)
                    SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: RiderColors.primary))
                  else
                    PhosphorIcon(icon, size: 16, color: RiderColors.muted),
                ],
              ),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 12, top: 6),
            child: Text(errorText!,
                style: rText(
                    size: 11.5,
                    weight: FontWeight.w600,
                    color: RiderColors.danger)),
          ),
      ],
    );
  }
}

/// Top row of an onboarding step: back to the previous step (when there is
/// one) and a way out of the application — sign out, plus a menu with help
/// and account deletion (reachable before approval: App Store 5.1.1(v)).
class OnbTopBar extends StatelessWidget {
  const OnbTopBar({super.key, this.onBack, this.onSignOut});

  final VoidCallback? onBack;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 0),
      child: Row(
        children: [
          if (onBack != null)
            Semantics(
              button: true,
              label: l10n.onbBack,
              child: RiderIconBtn(
                icon: context.isRtl
                    ? PhosphorIconsRegular.arrowRight
                    : PhosphorIconsRegular.arrowLeft,
                plain: true,
                onTap: onBack,
              ),
            ),
          const Spacer(),
          if (onSignOut != null)
            Obx(() {
              final busy = SessionService.to.busy.value;
              return TextButton.icon(
                onPressed: busy ? null : onSignOut,
                icon: busy
                    ? SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: RiderColors.muted))
                    : PhosphorIcon(PhosphorIconsRegular.signOut,
                        size: 16, color: RiderColors.muted),
                label: Text(l10n.actionSignOut,
                    style: rText(
                        size: 13,
                        weight: FontWeight.w700,
                        color: RiderColors.muted)),
              );
            }),
          if (onSignOut != null) const OnbAccountMenu(),
        ],
      ),
    );
  }
}

/// ⋮ on onboarding / review screens: support tickets and account deletion
/// for riders who can't reach Profile yet.
class OnbAccountMenu extends StatelessWidget {
  const OnbAccountMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopupMenuButton<String>(
      tooltip: l10n.onbMoreOptions,
      color: RiderColors.surface,
      icon: PhosphorIcon(PhosphorIconsBold.dotsThreeVertical,
          size: 20, color: RiderColors.muted),
      onSelected: (value) => switch (value) {
        'help' => AppNav.toSupportTickets(),
        'delete' => AppNav.toNamed(AppRoutes.accountDeletion),
        _ => null,
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'help',
          child: Row(children: [
            PhosphorIcon(PhosphorIconsRegular.lifebuoy,
                size: 18, color: RiderColors.ink),
            const SizedBox(width: 10),
            Text(l10n.supportTicketsTitle,
                style: rText(size: 14, weight: FontWeight.w600)),
          ]),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(children: [
            PhosphorIcon(PhosphorIconsRegular.userMinus,
                size: 18, color: RiderColors.danger),
            const SizedBox(width: 10),
            Text(l10n.profileDeleteAccount,
                style: rText(
                    size: 14,
                    weight: FontWeight.w600,
                    color: RiderColors.danger)),
          ]),
        ),
      ],
    );
  }
}

/// Small status pill for a document's review state.
class OnbDocStatusChip extends StatelessWidget {
  const OnbDocStatusChip({super.key, required this.document});

  final RiderDocumentInfo? document;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final doc = document;
    if (doc == null) {
      return RiderBadge(
          label: l10n.documentMissing, variant: RiderBadgeVariant.neutral);
    }
    if (doc.isApproved) {
      return RiderBadge(
          label: l10n.docStatusApproved,
          variant: RiderBadgeVariant.success,
          icon: PhosphorIconsBold.check);
    }
    if (doc.isRejected) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
        decoration: BoxDecoration(
            color: RiderColors.dangerSoft,
            borderRadius: BorderRadius.circular(999)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(PhosphorIconsBold.warning,
                size: 12, color: RiderColors.danger),
            const SizedBox(width: 4),
            Flexible(
              child: Text(l10n.docStatusRejected,
                  overflow: TextOverflow.ellipsis,
                  style: rText(
                      size: 11,
                      weight: FontWeight.w700,
                      color: RiderColors.danger)),
            ),
          ],
        ),
      );
    }
    return RiderBadge(
        label: l10n.docStatusReview,
        variant: RiderBadgeVariant.warning,
        icon: PhosphorIconsRegular.clock);
  }
}

/// A required document: what it is, where its review stands (with the
/// reviewer's reason when rejected), upload progress, and upload/replace.
class OnbDocCard extends StatelessWidget {
  const OnbDocCard({
    super.key,
    required this.title,
    required this.hint,
    required this.icon,
    required this.document,
    this.progress,
    this.canReplace = false,
    this.onUpload,
  });

  final String title;
  final String hint;
  final IconData icon;
  final RiderDocumentInfo? document;

  /// Null when idle; 0–1 while uploading (1 = saving).
  final double? progress;
  final bool canReplace;
  final VoidCallback? onUpload;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final doc = document;
    final rejected = doc?.isRejected ?? false;
    final uploading = progress != null;
    final (Color iconBg, Color iconFg) = doc == null
        ? (RiderColors.field, RiderColors.ink)
        : doc.isApproved
            ? (RiderColors.successSoft, RiderColors.successText)
            : rejected
                ? (RiderColors.dangerSoft, RiderColors.danger)
                : (RiderColors.warningSoft, RiderColors.warning);

    final String subtitle;
    if (doc == null) {
      subtitle = hint;
    } else if (rejected) {
      subtitle = doc.rejectionReason != null
          ? l10n.docRejectedReason(doc.rejectionReason!)
          : l10n.docRejectedNoReason;
    } else {
      subtitle = l10n.documentUploaded;
    }

    Widget action;
    if (uploading) {
      action = const SizedBox.shrink();
    } else if (doc == null) {
      action = _ActionPill(
          label: l10n.actionUpload,
          icon: PhosphorIconsRegular.uploadSimple,
          onTap: onUpload);
    } else if (rejected || canReplace) {
      action = _ActionPill(
          label: rejected ? l10n.docReupload : l10n.docReplace,
          icon: PhosphorIconsRegular.arrowsClockwise,
          onTap: onUpload,
          danger: rejected);
    } else {
      action = const SizedBox.shrink();
    }

    return RiderCard(
      padding: const EdgeInsets.all(13),
      borderColor: rejected ? RiderColors.danger : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    color: iconBg, borderRadius: BorderRadius.circular(13)),
                child:
                    Center(child: PhosphorIcon(icon, size: 22, color: iconFg)),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(TextSpan(children: [
                      TextSpan(
                          text: title,
                          style: rText(size: 14, weight: FontWeight.w700)),
                      TextSpan(
                          text: ' *',
                          style: rText(
                              size: 14,
                              weight: FontWeight.w800,
                              color: RiderColors.danger)),
                    ])),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: rText(
                            size: 12,
                            weight:
                                rejected ? FontWeight.w600 : FontWeight.w500,
                            color: rejected
                                ? RiderColors.danger
                                : RiderColors.muted,
                            height: 1.4)),
                    if (doc != null) ...[
                      const SizedBox(height: 7),
                      OnbDocStatusChip(document: doc),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              action,
            ],
          ),
          if (uploading) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress! >= 1 ? null : progress,
                minHeight: 5,
                color: RiderColors.primary,
                backgroundColor: RiderColors.field,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              progress! >= 1
                  ? l10n.docSaving
                  : l10n.docUploadingPercent((progress! * 100).round()),
              style: rText(
                  size: 11.5,
                  weight: FontWeight.w600,
                  color: RiderColors.muted),
            ),
          ],
        ],
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill(
      {required this.label,
      required this.icon,
      required this.onTap,
      this.danger = false});

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final fg = danger ? RiderColors.danger : RiderColors.primaryStrong;
    final enabled = onTap != null;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: danger ? RiderColors.dangerSoft : RiderColors.primarySoft,
        shape: StadiumBorder(
            side: BorderSide(
                color: danger ? RiderColors.danger : RiderColors.primary)),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PhosphorIcon(icon, size: 14, color: fg),
                const SizedBox(width: 5),
                Text(label,
                    style:
                        rText(size: 12.5, weight: FontWeight.w800, color: fg)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
