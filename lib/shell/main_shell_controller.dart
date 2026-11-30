import 'package:get/get.dart';

import '../features/dashboard/controllers/dashboard_controller.dart';
import '../features/deliveries/controllers/deliveries_controller.dart';
import '../features/earnings/controllers/earnings_controller.dart';
import '../features/profile/controllers/profile_controller.dart';

class MainShellController extends GetxController {
  final currentIndex = 0.obs;

  void onTabTapped(int index) => currentIndex.value = index;

  void goToTab(int index) => currentIndex.value = index;

  DashboardController get dashboard => Get.find<DashboardController>();
  DeliveriesController get deliveries => Get.find<DeliveriesController>();
  EarningsController get earnings => Get.find<EarningsController>();
  ProfileController get profile => Get.find<ProfileController>();
}
