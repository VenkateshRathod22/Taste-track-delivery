import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/state/rider_state.dart';
import '../onboarding_flow.dart';

class PayoutController extends GetxController {
  final method = 'mobile_wallet'.obs;
  final holder = TextEditingController();
  final provider = TextEditingController();
  final account = TextEditingController();
  final saving = false.obs;

  /// Opened from the profile to change details after onboarding, rather
  /// than as onboarding step 4.
  late final bool manage;

  RiderState get _state => Get.find<RiderState>();
  RiderProfile? get profile => _state.profile.value;

  /// Already saved, so the account field may stay blank to keep it.
  String? get savedMasked =>
      (profile?.hasPayout ?? false) ? profile!.payoutMasked : null;

  bool get isBank => method.value == 'bank';

  /// Approved riders' changes are re-checked before the next payout.
  bool get needsReverification => profile?.isApproved ?? false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    manage = args is Map && args['manage'] == true;
    final p = profile;
    method.value = p?.payoutMethod ?? 'mobile_wallet';
    holder.text = p?.payoutHolder ?? p?.name ?? '';
    provider.text = p?.payoutProvider ?? '';
  }

  String get _accountValue => account.text.replaceAll(RegExp(r'\s'), '');

  bool get _changed {
    final p = profile;
    if (p == null || !p.hasPayout) return true;
    return method.value != p.payoutMethod ||
        holder.text.trim() != (p.payoutHolder ?? '') ||
        provider.text.trim() != (p.payoutProvider ?? '') ||
        _accountValue.isNotEmpty;
  }

  Future<void> submit() async {
    if (saving.value) return;
    final number = _accountValue;
    if (holder.text.trim().isEmpty ||
        provider.text.trim().isEmpty ||
        (number.isEmpty && savedMasked == null)) {
      RiderState.toast(l10n.payout2FillRequired);
      return;
    }
    if (number.isNotEmpty && number.length < 4) {
      RiderState.toast(l10n.payout2AccountInvalid);
      return;
    }
    if (manage && !_changed) {
      RiderState.toast(l10n.payout2NoChanges);
      return;
    }

    saving.value = true;
    try {
      if (_changed) {
        _state.profile.value = await _state.repository.savePayoutDetails(
          method: method.value,
          accountHolder: holder.text.trim(),
          provider: provider.text.trim(),
          accountNumber: number.isEmpty ? null : number,
        );
        account.clear();
      }
      if (manage) {
        RiderState.toast(needsReverification
            ? '${l10n.payout2Saved} ${l10n.payout2Reverify}'
            : l10n.payout2Saved);
        Get.key.currentState?.maybePop();
        return;
      }
      _state.profile.value = await _state.repository.submit();
      AppNav.toUnderReview();
    } catch (error) {
      if (manage || !await _recover()) RiderState.showError(error);
    } finally {
      saving.value = false;
    }
  }

  /// After a failed submit, checks where the application really is. A
  /// timeout can hide a submit that went through, and a retry then reads
  /// "already submitted"; either way the review screen is the right place.
  /// Returns true when it moved the rider on.
  Future<bool> _recover() async {
    try {
      final fresh = await _state.loadProfile();
      if (fresh.isUnderReview || fresh.isApproved) {
        OnboardingFlow.resume(fresh);
        return true;
      }
      final step = OnboardingFlow.stepToFix(fresh);
      if (step < 4) {
        RiderState.toast(fresh.missing.containsKey('documents') ||
                fresh.rejectedDocuments.isNotEmpty
            ? l10n.documentsIncomplete
            : l10n.onbFillRequired);
        OnboardingFlow.goToStep(step);
        return true;
      }
    } catch (_) {}
    return false;
  }

  void back() {
    if (manage) {
      Get.key.currentState?.maybePop();
    } else {
      OnboardingFlow.back(4);
    }
  }

  void signOut() => OnboardingFlow.confirmSignOut();

  @override
  void onClose() {
    holder.dispose();
    provider.dispose();
    account.dispose();
    super.onClose();
  }
}
