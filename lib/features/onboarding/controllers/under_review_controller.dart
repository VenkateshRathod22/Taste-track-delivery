import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_profile.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/state/rider_state.dart';
import '../onboarding_flow.dart';

/// Waits on the review: checks every minute and whenever the app comes back
/// to the front. A `rider_status_changed` push is handled by
/// NotificationService, which reloads the profile (this screen re-renders
/// from it) and routes. Moves the rider on by itself once there's a decision.
class UnderReviewController extends GetxController with WidgetsBindingObserver {
  final checking = false.obs;

  static const pollInterval = Duration(seconds: 60);
  Timer? _poll;
  bool _inFlight = false;

  RiderState get _state => Get.find<RiderState>();
  RiderProfile? get profile => _state.profile.value;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    _poll = Timer.periodic(pollInterval, (_) => reload());
  }

  @override
  void onReady() {
    super.onReady();
    reload();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) reload();
  }

  /// Reloads the profile and acts on the result. Quiet unless [userAsked].
  Future<void> reload({bool userAsked = false}) async {
    if (_inFlight) return;
    _inFlight = true;
    if (userAsked) checking.value = true;
    try {
      final next = await _state.loadProfile();
      if (next.isApproved) {
        RiderState.toast(l10n.reviewApproved);
        AppNav.toMain();
      } else if (next.isUnderReview) {
        if (userAsked) RiderState.toast(l10n.reviewStillPending);
      } else if (!next.isRejected && !next.isSuspended) {
        // Sent back to draft: continue the application.
        OnboardingFlow.resume(next);
      }
      // Rejected and suspended are shown on this screen.
    } catch (error) {
      if (userAsked) RiderState.showError(error);
    } finally {
      _inFlight = false;
      checking.value = false;
    }
  }

  Future<void> checkStatus() => reload(userAsked: true);

  void fixApplication() {
    final p = profile;
    if (p == null) return;
    OnboardingFlow.goToStep(OnboardingFlow.stepToFix(p));
  }

  void openApp() => AppNav.toMain();

  void signOut() => OnboardingFlow.confirmSignOut();

  void openSupport() => AppNav.toSupportTickets();

  void deleteAccount() => AppNav.toNamed(AppRoutes.accountDeletion);

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _poll?.cancel();
    super.onClose();
  }
}
