import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/navigation/app_nav.dart';
import '../../../core/notifications/rider_inbox.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../onboarding/widgets/onb_widgets.dart';
import '../controllers/profile_controller.dart';
import '../widgets/personal_edit_sheet.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Obx(() {
          final profile = controller.profile;
          final name = profile?.name ?? '';
          final initial =
              name.isEmpty ? '?' : name.characters.first.toUpperCase();
          final vehicle =
              profile == null ? '' : l10n.vehicleLabel(profile.vehicleType);
          final meta = [
            vehicle,
            if ((profile?.vehiclePlate ?? '').isNotEmpty)
              ltr(profile!.vehiclePlate!),
            if (profile?.memberSince != null)
              l10n.profileSince(profile!.memberSince!),
          ].where((s) => s.isNotEmpty).join(' · ');
          final approved = profile?.isApproved ?? false;
          final rating = profile?.rating;
          final needsDocs = profile?.rejectedDocuments.isNotEmpty ?? false;
          final inbox = RiderInbox.maybe;
          final unreadNotices = inbox?.unreadTotal ?? 0;
          final supportUnread = inbox?.supportBadge ?? 0;
          final area = (profile?.zoneName ?? '').isNotEmpty
              ? profile!.zoneName!
              : (profile?.city ?? '').isNotEmpty
                  ? profile!.city!
                  : '—';

          return RefreshIndicator(
            color: RiderColors.primary,
            onRefresh: controller.reload,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              children: [
                Container(
                  color: RiderColors.surface,
                  padding: EdgeInsets.fromLTRB(
                      20, MediaQuery.paddingOf(context).top + 18, 20, 16),
                  child: Column(
                    children: [
                      Container(
                        width: 76,
                        height: 76,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: RiderColors.primary,
                            borderRadius: BorderRadius.circular(24)),
                        child: Text(initial,
                            style: rText(
                                size: 28,
                                weight: FontWeight.w800,
                                color: RiderColors.onPrimary)),
                      ),
                      const SizedBox(height: 12),
                      Text(name,
                          textAlign: TextAlign.center,
                          style: rText(size: 20, weight: FontWeight.w800)),
                      const SizedBox(height: 3),
                      Text(meta,
                          textAlign: TextAlign.center,
                          style: rText(
                              size: 13,
                              weight: FontWeight.w500,
                              color: RiderColors.muted)),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: approved
                              ? RiderColors.successSoft
                              : RiderColors.warningSoft,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          approved
                              ? l10n.profileApproved
                              : (profile?.statusLabel ?? ''),
                          style: rText(
                              size: 12,
                              weight: FontWeight.w800,
                              color: approved
                                  ? RiderColors.successText
                                  : RiderColors.warningText),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 14, 20, 14),
                  decoration: BoxDecoration(
                    color: RiderColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: RiderColors.border),
                  ),
                  child: Row(
                    children: [
                      _statCell(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            PhosphorIcon(PhosphorIconsFill.star,
                                size: 15, color: RiderColors.primary),
                            const SizedBox(width: 3),
                            Text(
                                rating == null
                                    ? '—'
                                    : NumberFormat('0.0', locale)
                                        .format(rating),
                                style:
                                    rText(size: 18, weight: FontWeight.w800)),
                          ],
                        ),
                        label: l10n.profileRating,
                      ),
                      _statCell(
                          child: Text(
                              NumberFormat.decimalPattern(locale)
                                  .format(profile?.deliveries ?? 0),
                              style: rText(size: 18, weight: FontWeight.w800)),
                          label: l10n.statDeliveries,
                          border: true),
                      _statCell(
                          child: Text(area,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: rText(size: 15, weight: FontWeight.w800)),
                          label: l10n.profileArea,
                          border: true),
                    ],
                  ),
                ),
                RiderMLabel(l10n.profileRiderSection),
                _menu(context, [
                  _MenuItem(
                      icon: PhosphorIconsRegular.user,
                      label: l10n.profile2Personal,
                      onTap: profile == null
                          ? null
                          : () => showPersonalEditSheet(context, profile)),
                  _MenuItem(
                      icon: PhosphorIconsRegular.moped,
                      label: l10n.profileVehicle,
                      value: vehicle,
                      alert: needsDocs,
                      onTap: () => _showVehicle(context)),
                  _MenuItem(
                      icon: PhosphorIconsRegular.money,
                      label: l10n.profile2Payout,
                      value: profile?.payoutMasked == null
                          ? null
                          : ltr(profile!.payoutMasked!),
                      alert: profile?.payoutPendingVerification ?? false,
                      onTap: () => _showPayout(context)),
                ]),
                RiderMLabel(l10n.profileAppSection),
                _menu(context, [
                  _MenuItem(
                      icon: PhosphorIconsRegular.bell,
                      label: l10n.inboxTitle,
                      value: unreadNotices > 0
                          ? l10n.inboxUnreadCount(unreadNotices)
                          : null,
                      alert: unreadNotices > 0,
                      onTap: AppNav.toInbox),
                  _MenuItem(
                      icon: PhosphorIconsRegular.translate,
                      label: l10n.profileLanguage,
                      value: controller.languageName,
                      onTap: controller.openLanguage),
                  _MenuItem(
                      icon: PhosphorIconsRegular.circleHalf,
                      label: l10n.themeAppearance,
                      value: controller.appearanceName,
                      onTap: controller.openAppearance),
                  _MenuItem(
                      icon: PhosphorIconsRegular.navigationArrow,
                      label: l10n.profileNavApp,
                      value: controller.navAppName.value,
                      onTap: controller.chooseNavApp),
                  _MenuItem(
                      icon: PhosphorIconsRegular.lifebuoy,
                      label: l10n.profileHelp,
                      value: supportUnread > 0
                          ? l10n.supportUnreadReplies(supportUnread)
                          : null,
                      alert: supportUnread > 0,
                      onTap: () => _showHelp(context)),
                  _MenuItem(
                      icon: PhosphorIconsRegular.fileText,
                      label: l10n.profile2Legal,
                      onTap: () => _showLegal(context)),
                ]),
                _menu(context, [
                  _MenuItem(
                      icon: PhosphorIconsRegular.userMinus,
                      label: l10n.profileDeleteAccount,
                      onTap: () => AppNav.toNamed(AppRoutes.accountDeletion)),
                  _MenuItem(
                      icon: PhosphorIconsRegular.signOut,
                      label: l10n.actionSignOut,
                      danger: true,
                      loading: controller.signingOut,
                      onTap: controller.signingOut ? null : controller.signOut),
                ]),
                const SizedBox(height: 24),
              ],
            ),
          );
        }),
      ),
    );
  }

  void _sheet(BuildContext context, String title, List<(String, Widget)> rows,
      {String? note, Widget? banner, List<Widget> actions = const []}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: RiderColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
            22, 22, 22, 22 + MediaQuery.paddingOf(sheetContext).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: rText(size: 17, weight: FontWeight.w800)),
            const SizedBox(height: 12),
            if (banner != null) ...[banner, const SizedBox(height: 8)],
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                        child: Text(row.$1,
                            style: rText(
                                size: 13.5,
                                weight: FontWeight.w500,
                                color: RiderColors.muted))),
                    const SizedBox(width: 10),
                    Flexible(child: row.$2),
                  ],
                ),
              ),
            if (note != null) ...[
              const SizedBox(height: 10),
              Text(note,
                  style: rText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: RiderColors.muted,
                      height: 1.5)),
            ],
            const SizedBox(height: 16),
            ...actions,
            RiderPrimaryBtn(
                label: sheetContext.l10n.actionClose,
                ghost: true,
                onPressed: () => Navigator.of(sheetContext).pop()),
          ],
        ),
      ),
    );
  }

  Widget _value(String text, {bool ltr = false}) => Text(
        text,
        textAlign: TextAlign.end,
        textDirection: ltr ? TextDirection.ltr : null,
        style: rText(size: 13.5, weight: FontWeight.w700),
      );

  /// Closes the sheet, then runs [action].
  VoidCallback _thenClose(BuildContext context, VoidCallback action) => () {
        Navigator.of(context).pop();
        action();
      };

  void _showVehicle(BuildContext context) {
    final l10n = context.l10n;
    final p = controller.profile;
    if (p == null) return;
    _sheet(
      context,
      l10n.profileVehicle,
      [
        (l10n.vehicleType, _value(l10n.vehicleLabel(p.vehicleType))),
        if ((p.vehiclePlate ?? '').isNotEmpty)
          (l10n.fieldPlate, _value(p.vehiclePlate!, ltr: true)),
        if ((p.licenseNumber ?? '').isNotEmpty)
          (l10n.fieldLicense, _value(p.licenseNumber!, ltr: true)),
        if ((p.vehicleModel ?? '').isNotEmpty)
          (l10n.fieldVehicleModel, _value(p.vehicleModel!)),
        for (final type in p.requiredDocuments)
          (
            l10n.documentLabel(type),
            Align(
                alignment: AlignmentDirectional.centerEnd,
                child: OnbDocStatusChip(document: p.document(type))),
          ),
      ],
      note: l10n.profile2VehicleViaSupport,
      actions: [
        RiderPrimaryBtn(
            label: l10n.profile2ManageDocuments,
            icon: PhosphorIconsBold.files,
            onPressed: _thenClose(context, controller.manageDocuments)),
        const SizedBox(height: 10),
      ],
    );
  }

  void _showPayout(BuildContext context) {
    final l10n = context.l10n;
    final p = controller.profile;
    if (p == null) return;
    _sheet(
      context,
      l10n.profile2Payout,
      [
        (l10n.fieldAccountHolder, _value(p.payoutHolder ?? '—')),
        (
          p.payoutMethod == 'bank' ? l10n.fieldBankName : l10n.fieldWalletName,
          _value(p.payoutProvider ?? '—')
        ),
        (
          p.payoutMethod == 'bank'
              ? l10n.fieldAccountNumber
              : l10n.fieldWalletNumber,
          _value(p.payoutMasked ?? '—', ltr: p.payoutMasked != null)
        ),
      ],
      banner: p.payoutPendingVerification
          ? Align(
              alignment: AlignmentDirectional.centerStart,
              child: RiderBadge(
                  label: l10n.payout2PendingVerification,
                  variant: RiderBadgeVariant.warning,
                  icon: PhosphorIconsRegular.clock),
            )
          : null,
      note: p.isApproved ? l10n.payout2Reverify : null,
      actions: [
        RiderPrimaryBtn(
            label: l10n.payout2Change,
            icon: PhosphorIconsBold.pencilSimple,
            onPressed: _thenClose(context, controller.changePayout)),
        const SizedBox(height: 10),
      ],
    );
  }

  void _showHelp(BuildContext context) {
    final l10n = context.l10n;
    final phone = controller.supportPhone;
    final email = controller.supportEmail;
    _sheet(
      context,
      l10n.profileHelp,
      [
        if (phone != null) (l10n.helpPhone, _value(phone, ltr: true)),
        if (email != null) (l10n.helpEmail, _value(email, ltr: true)),
      ],
      note: phone == null && email == null ? l10n.helpNoContact : null,
      actions: [
        // In-app support tickets (docs/DISPATCH_PARCELS_SUPPORT.md).
        RiderPrimaryBtn(
            label: l10n.supportTicketsTitle,
            icon: PhosphorIconsFill.lifebuoy,
            onPressed: _thenClose(context, AppNav.toSupportTickets)),
        const SizedBox(height: 10),
        if (phone != null) ...[
          RiderPrimaryBtn(
              label: l10n.helpCall,
              icon: PhosphorIconsFill.phone,
              onPressed: controller.callSupport),
          const SizedBox(height: 10),
        ],
        if (email != null) ...[
          RiderPrimaryBtn(
              label: l10n.helpSendEmail,
              icon: PhosphorIconsFill.envelopeSimple,
              ghost: true,
              onPressed: controller.emailSupport),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  void _showLegal(BuildContext context) {
    final l10n = context.l10n;
    _sheet(context, l10n.profile2Legal, const [], actions: [
      RiderPrimaryBtn(
          label: l10n.signIn2TermsLink,
          icon: PhosphorIconsRegular.fileText,
          ghost: true,
          onPressed: _thenClose(context, controller.openTerms)),
      const SizedBox(height: 10),
      RiderPrimaryBtn(
          label: l10n.signIn2PrivacyLink,
          icon: PhosphorIconsRegular.shieldCheck,
          ghost: true,
          onPressed: _thenClose(context, controller.openPrivacy)),
      const SizedBox(height: 10),
    ]);
  }

  Widget _statCell(
      {required Widget child, required String label, bool border = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: border
            ? BoxDecoration(
                border: BorderDirectional(
                    start: BorderSide(color: RiderColors.border)))
            : null,
        child: Column(
          children: [
            child,
            const SizedBox(height: 3),
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: rText(
                    size: 11,
                    weight: FontWeight.w500,
                    color: RiderColors.muted)),
          ],
        ),
      ),
    );
  }

  Widget _menu(BuildContext context, List<_MenuItem> items) {
    final isRtl = context.isRtl;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      decoration: BoxDecoration(
        color: RiderColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: RiderColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          return Column(
            children: [
              if (i > 0) Divider(height: 1, color: RiderColors.border),
              ListTile(
                onTap: item.onTap,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                leading: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: item.danger
                        ? RiderColors.dangerSoft
                        : RiderColors.primarySoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                      child: PhosphorIcon(item.icon,
                          size: 18,
                          color: item.danger
                              ? RiderColors.danger
                              : RiderColors.primary)),
                ),
                title: Text(item.label,
                    style: rText(
                        size: 14.5,
                        weight: FontWeight.w600,
                        color: item.danger
                            ? RiderColors.danger
                            : RiderColors.ink)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (item.alert)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                              color: RiderColors.danger,
                              shape: BoxShape.circle),
                        ),
                      ),
                    if (item.value != null && item.value!.isNotEmpty)
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 130),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(end: 8),
                          child: Text(item.value!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: rText(
                                  size: 12.5,
                                  weight: FontWeight.w500,
                                  color: RiderColors.muted)),
                        ),
                      ),
                    if (item.loading)
                      SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: RiderColors.danger))
                    else if (!item.danger)
                      PhosphorIcon(
                          isRtl
                              ? PhosphorIconsRegular.caretLeft
                              : PhosphorIconsRegular.caretRight,
                          size: 16,
                          color: RiderColors.muted),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem(
      {required this.icon,
      required this.label,
      this.value,
      this.danger = false,
      this.alert = false,
      this.loading = false,
      this.onTap});

  final IconData icon;
  final String label;
  final String? value;
  final bool danger;

  /// Something needs the rider's attention (a rejected document, payout
  /// details awaiting re-verification).
  final bool alert;
  final bool loading;
  final VoidCallback? onTap;
}
