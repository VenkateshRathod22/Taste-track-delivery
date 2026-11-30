import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/state/rider_state.dart';
import '../widgets/job_format.dart';

class ProofOfDeliveryController extends GetxController {
  final cashCollected = false.obs;
  final photo = Rxn<File>();
  Worker? _cancelWatch;

  RiderState get state => Get.find<RiderState>();
  RiderJob? get job => state.focused.value;

  @override
  void onInit() {
    super.onInit();
    // Cancelled while the rider was at the door: nothing left to confirm.
    _cancelWatch = ever<RiderJob?>(state.focused, (job) {
      if (job != null && job.isCancelled) {
        AppNav.popToMain();
        RiderState.toast(job.wasRemovedBySupport
            ? l10n.jobRemovedToast(job.number)
            : l10n.flowCancelledToast(job.number));
        state.focused.value = null;
      }
    });
  }

  Future<void> takePhoto() async {
    final picked = await ImagePicker().pickImage(
        source: ImageSource.camera, maxWidth: 1600, imageQuality: 80);
    if (picked != null) photo.value = File(picked.path);
  }

  Future<void> complete() async {
    final current = job;
    if (current == null) return;
    if (current.awaitingPayment) {
      RiderState.toast(l10n.podUnpaid);
      return;
    }
    if (current.collectsAtDoor && !cashCollected.value) {
      RiderState.toast(l10n.podConfirmCashFirst);
      return;
    }
    final payout = JobFormat.money(current.payout, currency: current.currency);
    if (await state.deliver(current,
        proof: photo.value, cashCollected: cashCollected.value)) {
      AppNav.popToMain();
      RiderState.toast(l10n.podCompleted(payout));
    }
  }

  @override
  void onClose() {
    _cancelWatch?.dispose();
    super.onClose();
  }
}
