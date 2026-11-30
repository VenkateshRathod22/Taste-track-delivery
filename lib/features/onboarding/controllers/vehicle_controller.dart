import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/state/rider_state.dart';
import '../onboarding_flow.dart';

class VehicleController extends GetxController {
  final type = 'bike'.obs;
  final plate = TextEditingController();
  final model = TextEditingController();
  final color = TextEditingController();
  final license = TextEditingController();
  final saving = false.obs;

  static const types = ['bike', 'car', 'bicycle', 'walk'];

  RiderState get _state => Get.find<RiderState>();

  bool get motorised => type.value == 'bike' || type.value == 'car';

  @override
  void onInit() {
    super.onInit();
    final profile = _state.profile.value;
    type.value = profile?.vehicleType ?? 'bike';
    plate.text = profile?.vehiclePlate ?? '';
    model.text = profile?.vehicleModel ?? '';
    color.text = profile?.vehicleColor ?? '';
    license.text = profile?.licenseNumber ?? '';
  }

  Future<void> continueNext() async {
    if (saving.value) return;
    if (motorised &&
        (plate.text.trim().isEmpty || license.text.trim().isEmpty)) {
      RiderState.toast(l10n.onbVehicleFillRequired);
      return;
    }
    saving.value = true;
    try {
      String? orNull(TextEditingController c) =>
          c.text.trim().isEmpty ? null : c.text.trim();
      _state.profile.value = await _state.repository.updateProfile({
        'vehicle_type': type.value,
        'vehicle_plate': motorised ? orNull(plate) : null,
        'vehicle_model': orNull(model),
        'vehicle_color': orNull(color),
        'license_number': motorised ? orNull(license) : null,
      });
      AppNav.toDocuments();
    } catch (error) {
      RiderState.showError(error);
    } finally {
      saving.value = false;
    }
  }

  void back() => OnboardingFlow.back(2);

  void signOut() => OnboardingFlow.confirmSignOut();

  @override
  void onClose() {
    plate.dispose();
    model.dispose();
    color.dispose();
    license.dispose();
    super.onClose();
  }
}
