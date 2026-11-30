import 'package:get/get.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/state/rider_state.dart';
import '../onboarding_flow.dart';

class SplashController extends GetxController {
  final failed = false.obs;
  bool _starting = false;

  @override
  void onReady() {
    super.onReady();
    start();
  }

  Future<void> start() async {
    if (_starting) return;
    _starting = true;
    failed.value = false;
    try {
      final auth = Get.find<AuthRepository>();
      if (!auth.isSignedIn) {
        await Future.delayed(const Duration(milliseconds: 500));
        AppNav.toSignIn();
        return;
      }
      final profile = await Get.find<RiderState>().loadProfile();
      OnboardingFlow.resume(profile);
    } on ApiException catch (error) {
      if (error.isUnauthenticated || error.statusCode == 403) {
        await OnboardingFlow.signOut();
      } else {
        failed.value = true;
      }
    } catch (_) {
      failed.value = true;
    } finally {
      _starting = false;
    }
  }
}
