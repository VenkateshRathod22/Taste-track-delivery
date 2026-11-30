import 'package:get/get.dart';

import '../../../core/models/rider_earnings.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/state/rider_state.dart';

class EarningsController extends GetxController {
  final period = 0.obs;

  static const keys = ['today', 'week', 'month'];

  RiderState get state => Get.find<RiderState>();
  RiderEarnings get earnings => state.earnings.value;
  EarningsPeriod get selected => earnings.period(keys[period.value]);

  bool get loaded => state.earningsLoaded.value;
  bool get failed => state.earningsError.value;

  Future<void> reload() => state.refreshEarnings();

  void openCashLedger() => AppNav.toCashLedger();

  void openPayouts() => AppNav.toRiderPayouts();
}
