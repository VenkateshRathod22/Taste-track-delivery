import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../data/document_upload.dart';
import '../onboarding_flow.dart';
import '../../../core/notifications/rider_inbox.dart';

class DocumentsController extends GetxController {
  /// The document type being uploaded, if any.
  final uploading = RxnString();

  /// 0–1 while bytes are sent; 1 while the server saves the document.
  final progress = 0.0.obs;
  final _picker = ImagePicker();

  /// Opened from the profile (or the review screen) to replace documents
  /// rather than as onboarding step 3.
  late final bool manage;

  RiderState get _state => Get.find<RiderState>();
  RiderProfile? get profile => _state.profile.value;

  List<String> get required => profile?.requiredDocuments ?? const [];

  RiderDocumentInfo? document(String type) => profile?.document(type);

  bool isUploaded(String type) => profile?.documents.containsKey(type) ?? false;

  bool isRejected(String type) => document(type)?.isRejected ?? false;

  /// Uploaded docs can be swapped while the application is still editable;
  /// rejected ones can always be re-uploaded.
  bool canReplace(String type) =>
      isRejected(type) || (profile?.isEditable ?? false);

  bool get hasRejected => required.any(isRejected);

  bool get complete =>
      required.every((type) => isUploaded(type) && !isRejected(type));

  @override
  void onInit() {
    super.onInit();
    RiderInbox.maybe?.markAreaRead(InboxArea.documents);
    final args = Get.arguments;
    manage = args is Map && args['manage'] == true;
  }

  Future<void> upload(String type) async {
    if (uploading.value != null) return;
    final source = await _chooseSource();
    if (source == null) return;
    final XFile? picked;
    try {
      picked = await _picker.pickImage(
          source: source, maxWidth: 1600, maxHeight: 1600, imageQuality: 80);
    } catch (error) {
      RiderState.showError(error);
      return;
    }
    if (picked == null) return;

    final replacing = isUploaded(type);
    uploading.value = type;
    progress.value = 0;
    try {
      final url = await uploadWithProgress(File(picked.path),
          folder: 'rider-documents',
          onProgress: (value) => progress.value = value);
      progress.value = 1;
      _state.profile.value = await _state.repository.attachDocument(type, url);
      if (replacing || manage) RiderState.toast(l10n.docReplaced);
    } catch (error) {
      RiderState.showError(error);
    } finally {
      uploading.value = null;
      progress.value = 0;
    }
  }

  void continueNext() {
    if (manage) {
      back();
      return;
    }
    if (!complete) {
      RiderState.toast(
          hasRejected ? l10n.docFixRejected : l10n.documentsIncomplete);
      return;
    }
    AppNav.toPayout();
  }

  void back() {
    if (manage) {
      Get.key.currentState?.maybePop();
    } else {
      OnboardingFlow.back(3);
    }
  }

  void signOut() => OnboardingFlow.confirmSignOut();

  Future<ImageSource?> _chooseSource() {
    final context = Get.context!;
    return showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: RiderColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(sheetContext.l10n.documentsChooseSource,
                  style: rText(size: 16, weight: FontWeight.w800)),
              const SizedBox(height: 12),
              ListTile(
                leading:
                    Icon(Icons.photo_camera_outlined, color: RiderColors.ink),
                title: Text(sheetContext.l10n.sourceCamera,
                    style: rText(size: 14.5)),
                onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
              ),
              ListTile(
                leading:
                    Icon(Icons.photo_library_outlined, color: RiderColors.ink),
                title: Text(sheetContext.l10n.sourceGallery,
                    style: rText(size: 14.5)),
                onTap: () =>
                    Navigator.of(sheetContext).pop(ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
