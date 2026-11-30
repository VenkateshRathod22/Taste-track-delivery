import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/state/rider_state.dart';
import '../onboarding_flow.dart';
import '../widgets/onb_widgets.dart';
import '../widgets/zone_picker.dart';

class PersonalInfoController extends GetxController {
  final name = TextEditingController();
  final email = TextEditingController();
  final city = TextEditingController();
  final zone = Rxn<RiderZone>();
  final dateOfBirth = Rxn<DateTime>();
  final saving = false.obs;

  /// Field errors shown after a failed continue.
  final emailError = RxnString();
  final zoneError = RxnString();

  RiderState get _state => Get.find<RiderState>();

  String get phone => _state.profile.value?.phone ?? '';

  String? get rejectionReason {
    final profile = _state.profile.value;
    return profile?.isRejected ?? false ? profile?.rejectionReason : null;
  }

  @override
  void onInit() {
    super.onInit();
    final profile = _state.profile.value;
    name.text = profile?.name ?? '';
    email.text = profile?.email ?? '';
    city.text = profile?.city ?? '';
    dateOfBirth.value = profile?.dateOfBirth;
    if (profile?.zoneId != null) {
      zone.value =
          RiderZone(id: profile!.zoneId!, name: profile.zoneName ?? '');
    }
  }

  Future<void> chooseZone(BuildContext context) async {
    final picked = await showZonePicker(context, selectedId: zone.value?.id);
    if (picked == null) return;
    zone.value = picked;
    zoneError.value = null;
    // Prefill the city from the zone when the rider hasn't typed one.
    if (city.text.trim().isEmpty && picked.city != null) {
      city.text = picked.city!;
    }
  }

  Future<void> chooseDateOfBirth(BuildContext context) async {
    final picked = await pickDateOfBirth(context, dateOfBirth.value);
    if (picked != null) dateOfBirth.value = picked;
  }

  Future<void> continueNext() async {
    if (saving.value) return;
    final mail = email.text.trim();
    emailError.value =
        mail.isNotEmpty && !isValidEmail(mail) ? l10n.onbEmailInvalid : null;
    zoneError.value = zone.value == null ? l10n.zoneRequired : null;
    if (name.text.trim().isEmpty || city.text.trim().isEmpty) {
      RiderState.toast(l10n.onbFillRequired);
      return;
    }
    if (emailError.value != null || zoneError.value != null) return;

    saving.value = true;
    try {
      _state.profile.value = await _state.repository.updateProfile({
        'name': name.text.trim(),
        'email': mail.isEmpty ? null : mail,
        'city': city.text.trim(),
        'zone_id': zone.value!.id,
        'date_of_birth':
            dateOfBirth.value == null ? null : apiDate(dateOfBirth.value!),
      });
      AppNav.toVehicle();
    } catch (error) {
      RiderState.showError(error);
    } finally {
      saving.value = false;
    }
  }

  void signOut() => OnboardingFlow.confirmSignOut();

  @override
  void onClose() {
    name.dispose();
    email.dispose();
    city.dispose();
    super.onClose();
  }
}
