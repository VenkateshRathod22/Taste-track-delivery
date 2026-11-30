import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/device/device_readiness.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/state/rider_state.dart';
import '../../flow/widgets/decline_offer_dialog.dart';
import '../widgets/readiness_sheet.dart';

class DashboardController extends GetxController {
  DashboardController({DeviceReadiness? readiness})
      : readiness = readiness ?? DeviceReadiness();

  final DeviceReadiness readiness;

  RiderState get state => Get.find<RiderState>();

  /// The checklist is shown at most once per app session for recommended
  /// items only; missing required items show it every time.
  bool _recommendedShown = false;

  void Function()? _removeMainListener;
  AppLifecycleListener? _lifecycle;

  @override
  void onInit() {
    super.onInit();
    try {
      // Back from Settings: the battery reminder may be gone.
      _lifecycle = AppLifecycleListener(onResume: checkBatteryRisk);
    } catch (_) {}
    // Back on the home tabs from a flow screen: jobs and offers may have
    // moved on while the rider was away.
    _removeMainListener = AppNav.addMainShownListener(() {
      if (state.profile.value != null) state.refreshJobs();
    });
  }

  @override
  void onReady() {
    super.onReady();
    state.refreshAll();
    unawaited(checkBatteryRisk());
  }

  @override
  void onClose() {
    _lifecycle?.dispose();
    _removeMainListener?.call();
    super.onClose();
  }

  Future<void> reload() => state.refreshAll();

  void retryJobs() => state.refreshJobs();

  /// Going online first checks the phone is ready (notifications, location,
  /// battery); a checklist blocks it until the required items are fixed.
  /// Going offline asks first mid-delivery.
  Future<void> toggleOnline() async {
    if (state.isOnline || state.profile.value == null) {
      await state.toggleOnline();
      return;
    }
    if (!await ensureReady()) return;
    await state.setOnline(true);
  }

  /// True when the rider may go online now (after the checklist if needed).
  /// Strongly recommended items (battery exemption, a muted job channel,
  /// full-screen offers) bring the checklist back every time.
  Future<bool> ensureReady() async {
    final report = await readiness.check();
    if (report.allOk) return true;
    if (report.canGoOnline && _recommendedShown && !report.strongMissing) {
      return true;
    }
    _recommendedShown = true;
    final ok = await ReadinessSheet.show(readiness, report);
    unawaited(checkBatteryRisk());
    return ok;
  }

  /// Online without the battery exemption: Android may stop the app (and
  /// its job alerts) with the screen off. The dashboard keeps a reminder.
  final batteryRisk = false.obs;

  Future<void> checkBatteryRisk() async {
    try {
      batteryRisk.value = await readiness.batteryAtRisk();
    } catch (_) {
      batteryRisk.value = false;
    }
  }

  /// "Fix" on the battery reminder.
  Future<void> fixBattery() async {
    await readiness.fix(const ReadinessCheck(
        ReadinessItem.battery, ReadinessState.missing,
        critical: false, strong: true));
  }

  /// "Go online" on the offline banner.
  Future<void> goOnlineAgain() async {
    if (!await ensureReady()) return;
    await state.setOnline(true);
  }

  void dismissOfflineNotice() => state.dismissOfflineNotice();

  void openActive(RiderJob job) => state.openJob(job);

  void viewRequest(RiderJob job) => state.openRequest(job.id);

  /// The ✕ on a pool card: asks first — "skip for now" (offered again in a
  /// few minutes if still free) or "decline" (never offered again).
  Future<void> decline(RiderJob job) async {
    final choice = await DeclineOfferDialog.show(job);
    switch (choice) {
      case DeclineChoice.skip:
        state.decline(job, reason: 'expired');
      case DeclineChoice.decline:
        state.decline(job);
      case null:
        break;
    }
  }

  bool overCashCap(RiderJob job) => state.overCashCap(job);

  void openRoute() => AppNav.toBatchRoute();
}
