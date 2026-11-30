import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/onboarding_widgets.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/documents_controller.dart';
import '../onboarding_flow.dart';
import '../widgets/onb_widgets.dart';

class DocumentsScreen extends GetView<DocumentsController> {
  const DocumentsScreen({super.key});

  static const _icons = {
    'national_id': PhosphorIconsFill.identificationCard,
    'driving_license': PhosphorIconsFill.fileText,
    'vehicle_registration': PhosphorIconsFill.carProfile,
    'profile_photo': PhosphorIconsFill.userCircle,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final manage = controller.manage;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: RiderOnbScaffold(
        body: Obx(() {
          final uploading = controller.uploading.value;
          final progress = controller.progress.value;
          return ListView(
            children: [
              OnbTopBar(
                  onBack: controller.back,
                  onSignOut: manage ? null : controller.signOut),
              RiderOnbHeader(
                  kicker: manage
                      ? l10n.profileVehicle
                      : l10n.onbStep(3, OnboardingFlow.totalSteps),
                  title: manage ? l10n.docManageTitle : l10n.documentsTitle,
                  subtitle:
                      manage ? l10n.docManageSubtitle : l10n.documentsSubtitle),
              if (!manage) const RiderSteps5(step: 3),
              if (manage) const SizedBox(height: 10),
              if (controller.hasRejected)
                RiderInfoBar(
                    icon: PhosphorIconsFill.warningCircle,
                    text: l10n.docFixRejected),
              for (final type in controller.required)
                OnbDocCard(
                  title: l10n.documentLabel(type),
                  hint: l10n.documentHint(type),
                  icon: _icons[type] ?? PhosphorIconsFill.file,
                  document: controller.document(type),
                  progress: uploading == type ? progress : null,
                  canReplace: controller.canReplace(type),
                  onUpload:
                      uploading == null ? () => controller.upload(type) : null,
                ),
              RiderInfoBar(
                  icon: PhosphorIconsFill.lockKey, text: l10n.documentsPrivacy),
              const SizedBox(height: 82),
            ],
          );
        }),
        footer: RiderStickyFooter(
          child: Obx(() {
            final busy = controller.uploading.value != null;
            return RiderPrimaryBtn(
              label: manage ? l10n.actionDone : l10n.docContinue,
              icon: manage ? PhosphorIconsBold.check : context.forwardArrow,
              onPressed: busy || (!manage && !controller.complete)
                  ? null
                  : controller.continueNext,
            );
          }),
        ),
      ),
    );
  }
}
