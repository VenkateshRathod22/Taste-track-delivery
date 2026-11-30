import 'package:get/get.dart';

import '../../features/dashboard/controllers/dashboard_controller.dart';
import '../../features/deliveries/controllers/deliveries_controller.dart';
import '../../features/earnings/controllers/earnings_controller.dart';
import '../../features/profile/controllers/profile_controller.dart';
import '../../shell/main_shell_controller.dart';

/// The home tabs. Runs from the `/main` GetPage, so GetX links every
/// controller to that route: they live while the shell is in the stack
/// (pushed flow screens don't dispose it) and are deleted when it leaves —
/// e.g. on sign-out — so the next rider starts on a fresh Home tab with
/// nothing left over. Not permanent on purpose.
class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainShellController());
    Get.put(DashboardController());
    Get.put(DeliveriesController());
    Get.put(EarningsController());
    Get.put(ProfileController());
  }

  /// Force-deletes the tab controllers. [SessionService] calls this after
  /// sign-out once the shell is gone, as a safety net for anything still
  /// registered (e.g. put permanently elsewhere).
  static void deleteAll() {
    if (Get.isRegistered<ProfileController>()) {
      Get.delete<ProfileController>(force: true);
    }
    if (Get.isRegistered<EarningsController>()) {
      Get.delete<EarningsController>(force: true);
    }
    if (Get.isRegistered<DeliveriesController>()) {
      Get.delete<DeliveriesController>(force: true);
    }
    if (Get.isRegistered<DashboardController>()) {
      Get.delete<DashboardController>(force: true);
    }
    if (Get.isRegistered<MainShellController>()) {
      Get.delete<MainShellController>(force: true);
    }
  }

  static bool get isRegistered => Get.isRegistered<MainShellController>();
}
