import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/models/route_stop.dart';
import '../../../core/session/session_service.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/onboarding_widgets.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/under_review_controller.dart';
import '../data/support_contacts.dart';

/// Pending review, a rejected application, or a suspended account — whichever
/// the rider's status is right now.
class UnderReviewScreen extends GetView<UnderReviewController> {
  const UnderReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: SafeArea(
          child: Obx(() {
            final profile = controller.profile;
            final children = profile?.isSuspended ?? false
                ? _suspended(context)
                : profile?.isRejected ?? false
                    ? _rejected(context, profile!)
                    : _pending(context);
            return RefreshIndicator(
              color: RiderColors.primary,
              onRefresh: controller.checkStatus,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  ...children,
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                    child: RiderPrimaryBtn(
                        label: context.l10n.supportTicketsTitle,
                        icon: PhosphorIconsRegular.lifebuoy,
                        ghost: true,
                        onPressed: controller.openSupport),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                    child: RiderPrimaryBtn(
                        label: context.l10n.actionSignOut,
                        ghost: true,
                        loading: SessionService.to.busy.value,
                        onPressed: controller.signOut),
                  ),
                  // App Store 5.1.1(v): deletion before approval too.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    child: Center(
                      child: TextButton.icon(
                        onPressed: controller.deleteAccount,
                        icon: PhosphorIcon(PhosphorIconsRegular.userMinus,
                            size: 16, color: RiderColors.danger),
                        label: Text(context.l10n.profileDeleteAccount,
                            style: rText(
                                size: 13.5,
                                weight: FontWeight.w700,
                                color: RiderColors.danger)),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _hero({
    required IconData icon,
    required String title,
    required String subtitle,
    String? pill,
    IconData pillIcon = PhosphorIconsRegular.clock,
  }) {
    final onPrimary = RiderColors.onPrimary;
    final base = HSLColor.fromColor(RiderColors.primary);
    final lighter =
        base.withLightness((base.lightness + 0.08).clamp(0.0, 1.0)).toColor();
    final darker =
        base.withLightness((base.lightness - 0.1).clamp(0.0, 1.0)).toColor();
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: RadialGradient(
          center: const Alignment(0, -1),
          radius: 1.3,
          colors: [lighter, RiderColors.primary, darker],
          stops: const [0, 0.45, 1],
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: onPrimary.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child:
                Center(child: PhosphorIcon(icon, size: 38, color: onPrimary)),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: rText(
                size: 21,
                weight: FontWeight.w800,
                color: onPrimary,
                letterSpacing: -0.02 * 21),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: rText(
                size: 13.5,
                height: 1.5,
                weight: FontWeight.w500,
                color: onPrimary.withValues(alpha: 0.88)),
          ),
          if (pill != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
              decoration: BoxDecoration(
                color: onPrimary.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PhosphorIcon(pillIcon, size: 14, color: onPrimary),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(pill,
                        style: rText(
                            size: 12,
                            weight: FontWeight.w700,
                            color: onPrimary)),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  List<Widget> _pending(BuildContext context) {
    final l10n = context.l10n;
    return [
      _hero(
        icon: PhosphorIconsFill.shieldCheck,
        title: l10n.reviewTitle,
        subtitle: l10n.reviewSubtitle,
        pill: l10n.reviewEta,
      ),
      RiderMLabel(l10n.reviewStatusLabel),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            RiderProgressStep(
                title: l10n.reviewStepProfile,
                subtitle: l10n.reviewStepProfileSub,
                state: RouteStopState.done),
            RiderProgressStep(
                title: l10n.reviewStepDocuments2,
                subtitle: l10n.reviewStepDocumentsSub,
                state: RouteStopState.done),
            RiderProgressStep(
                title: l10n.reviewStepPending,
                subtitle: l10n.reviewStepPendingSub,
                state: RouteStopState.current),
            RiderProgressStep(
                title: l10n.reviewStepApproved,
                subtitle: l10n.reviewStepApprovedSub,
                state: RouteStopState.todo,
                showLine: false),
          ],
        ),
      ),
      RiderInfoBar(
          tinted: false,
          icon: PhosphorIconsFill.lightbulb,
          text: '${l10n.reviewNotice} ${l10n.reviewAutoCheck}'),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
        child: RiderPrimaryBtn(
          label: l10n.reviewCheckStatus,
          icon: PhosphorIconsBold.arrowsClockwise,
          loading: controller.checking.value,
          onPressed: controller.checkStatus,
        ),
      ),
    ];
  }

  List<Widget> _rejected(BuildContext context, RiderProfile profile) {
    final l10n = context.l10n;
    final reason = profile.rejectionReason;
    final documents = profile.rejectedDocuments;
    return [
      _hero(
        icon: PhosphorIconsFill.warningCircle,
        title: l10n.reviewRejectedTitle,
        subtitle: l10n.reviewRejectedSubtitle,
      ),
      if (reason != null) ...[
        RiderMLabel(l10n.reviewRejectedReason),
        RiderCard(
          padding: const EdgeInsets.all(14),
          borderColor: RiderColors.danger,
          child: Text(reason,
              style: rText(size: 13.5, weight: FontWeight.w600, height: 1.45)),
        ),
      ],
      if (documents.isNotEmpty) ...[
        RiderMLabel(l10n.reviewDocumentsToFix),
        for (final doc in documents)
          RiderCard(
            padding: const EdgeInsets.all(13),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PhosphorIcon(PhosphorIconsFill.fileX,
                    size: 22, color: RiderColors.danger),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.documentLabel(doc.type),
                          style: rText(size: 14, weight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Text(
                          doc.rejectionReason != null
                              ? l10n.docRejectedReason(doc.rejectionReason!)
                              : l10n.docRejectedNoReason,
                          style: rText(
                              size: 12.5,
                              weight: FontWeight.w500,
                              color: RiderColors.danger,
                              height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
        child: RiderPrimaryBtn(
          label: l10n.reviewFixApplication,
          icon: PhosphorIconsBold.pencilSimple,
          onPressed: controller.fixApplication,
        ),
      ),
    ];
  }

  List<Widget> _suspended(BuildContext context) {
    final l10n = context.l10n;
    final phone = SupportContacts.phone;
    final email = SupportContacts.email;
    return [
      _hero(
        icon: PhosphorIconsFill.prohibit,
        title: l10n.reviewSuspendedTitle,
        subtitle: l10n.reviewSuspendedSubtitle,
      ),
      if (controller.profile?.rejectionReason != null)
        RiderCard(
          padding: const EdgeInsets.all(14),
          child: Text(controller.profile!.rejectionReason!,
              style: rText(size: 13.5, weight: FontWeight.w600, height: 1.45)),
        ),
      RiderMLabel(l10n.reviewContactSupport),
      if (phone == null && email == null)
        RiderInfoBar(
            tinted: false,
            icon: PhosphorIconsFill.info,
            text: l10n.helpNoContact),
      if (phone != null)
        _contactRow(PhosphorIconsFill.phone, l10n.helpPhone, ltr(phone),
            SupportContacts.call),
      if (email != null)
        _contactRow(PhosphorIconsFill.envelopeSimple, l10n.helpEmail,
            ltr(email), SupportContacts.sendEmail),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
        child: RiderPrimaryBtn(
          label: l10n.reviewOpenApp,
          icon: context.forwardArrow,
          onPressed: controller.openApp,
        ),
      ),
    ];
  }

  Widget _contactRow(
      IconData icon, String label, String value, VoidCallback onTap) {
    return RiderCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: RiderColors.primarySoft,
                borderRadius: BorderRadius.circular(10)),
            child: Center(
                child:
                    PhosphorIcon(icon, size: 18, color: RiderColors.primary)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: rText(
                        size: 11.5,
                        weight: FontWeight.w600,
                        color: RiderColors.muted)),
                Text(value, style: rText(size: 14, weight: FontWeight.w700)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
