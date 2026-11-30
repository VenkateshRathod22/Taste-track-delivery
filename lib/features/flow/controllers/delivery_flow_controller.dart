import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/navigation/nav_apps.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/theme/rider_colors.dart';
import '../widgets/failed_delivery_sheet.dart';
import '../widgets/issue_sheet.dart';
import '../widgets/job_format.dart';

class DeliveryFlowController extends GetxController {
  RiderState get state => Get.find<RiderState>();
  RiderJob? get job => state.focused.value;

  Worker? _cancelWatch;
  Worker? _stageWatch;
  Worker? _chatWatch;
  AppLifecycleListener? _lifecycle;
  bool _cancelNoticeShown = false;

  /// Ticks once a second while the rider waits at the door (wait timer).
  final now = DateTime.now().obs;
  Timer? _clock;

  /// Customer messages on this job the rider hasn't read (chat badge).
  final chatUnread = 0.obs;
  Timer? _chatPoll;
  static const chatPollInterval = Duration(seconds: 15);

  /// Heading to or at the store (or taking a failed delivery back); after
  /// pickup the customer is the next stop.
  bool get atStoreLeg {
    final stage = job?.stage;
    return stage == RiderStage.assigned ||
        stage == RiderStage.toStore ||
        stage == RiderStage.returning;
  }

  @override
  void onInit() {
    super.onInit();
    _cancelWatch = ever<RiderJob?>(state.focused, (job) {
      if (job != null && job.isCancelled && !_cancelNoticeShown) {
        _cancelNoticeShown = true;
        RiderState.toast(job.wasRemovedBySupport
            ? l10n.jobRemovedToast(job.number)
            : l10n.flowCancelledToast(job.number));
      }
    });
    _stageWatch = ever<RiderJob?>(state.focused, (_) => _syncClock());
    _syncClock();
    // Catch up straight away rather than waiting for the next poll.
    refreshJob();
    refreshChatUnread();
    _startChatPoll();
    // A chat push for this job: the badge moves now, then the server's
    // count confirms it.
    _chatWatch = ever<int>(state.chatSignal, (_) {
      final current = job;
      if (current == null || current.isParcel) return;
      final order = state.lastChatOrder;
      if (order != null && order != current.id && order != current.serverId) {
        return;
      }
      chatUnread.value++;
      refreshChatUnread();
    });
    // The chat poll is for a rider looking at the screen; the location
    // service keeps the app alive in the background all shift long.
    try {
      _lifecycle = AppLifecycleListener(
        onResume: () {
          refreshChatUnread();
          _startChatPoll();
        },
        onHide: _stopChatPoll,
      );
    } catch (_) {}
  }

  void _startChatPoll() {
    _chatPoll ??=
        Timer.periodic(chatPollInterval, (_) => refreshChatUnread());
  }

  void _stopChatPoll() {
    _chatPoll?.cancel();
    _chatPoll = null;
  }

  /// Unread customer messages for the focused order (parcels have no chat).
  Future<void> refreshChatUnread() async {
    final current = job;
    if (current == null || current.isParcel || current.isCancelled) {
      chatUnread.value = 0;
      return;
    }
    try {
      final unread = await state.repository.chatUnread();
      if (job?.id == current.id) {
        chatUnread.value = unread[current.serverId] ?? 0;
      }
    } catch (_) {
      // Keep the last count; the next poll tries again.
    }
  }

  void _syncClock() {
    final waiting = job?.stage == RiderStage.atCustomer;
    if (waiting) {
      _clock ??= Timer.periodic(
          const Duration(seconds: 1), (_) => now.value = DateTime.now());
    } else {
      _clock?.cancel();
      _clock = null;
    }
  }

  /// How long the rider has been at the door.
  Duration get waited {
    final arrived = job?.arrivedAtDropoffAt;
    if (arrived == null) return Duration.zero;
    final d = now.value.difference(arrived);
    return d.isNegative ? Duration.zero : d;
  }

  Future<void> refreshJob() async {
    final current = job;
    if (current == null || current.isCancelled) return;
    try {
      final fresh = await state.repository.job(current.id);
      if (state.focused.value?.id == current.id) {
        // An offer view means it's back in the pool: no longer ours.
        state.focused.value =
            fresh.isOffer ? current.cancelled(RiderJobEnd.unassigned) : fresh;
      }
    } on ApiException catch (error) {
      if ((error.statusCode == 404 || error.statusCode == 403) &&
          state.focused.value?.id == current.id) {
        state.focused.value = current.cancelled(RiderJobEnd.unassigned);
        state.refreshJobs();
      }
    } catch (_) {}
  }

  /// Back to the home tabs (after a cancellation or giving the job up).
  void exitToDashboard() {
    if (state.focused.value?.isCancelled ?? false) state.focused.value = null;
    AppNav.popToMain();
  }

  Future<void> primary() async {
    final current = job;
    if (current == null) return;
    if (current.isCancelled) {
      exitToDashboard();
      return;
    }
    switch (current.stage) {
      case RiderStage.atCustomer:
        AppNav.toProofOfDelivery();
        return;
      case RiderStage.returning:
        await returnedToStore();
        return;
      case RiderStage.toCustomer:
        if (await state.arrivedAtDropoff(current)) {
          RiderState.toast(l10n.flowCustomerToldArrived);
        }
        return;
      default:
        break;
    }
    if (current.stage == RiderStage.toStore && !current.isReadyForPickup) {
      // Ask the server anyway — the store may have marked it ready just now.
      await refreshJob();
      final latest = job;
      if (latest == null || latest.isCancelled) return;
      if (!latest.isReadyForPickup && latest.status != 'picked_up') {
        RiderState.toast(l10n.flowStoreNotReady);
        return;
      }
    }
    final latest = job;
    if (latest == null) return;
    if (latest.stage == RiderStage.toStore && latest.collectsAtPickup) {
      final confirmed = await _confirmCashAtPickup(latest);
      if (!confirmed) return;
      await state.advance(latest, cashCollected: true);
      return;
    }
    await state.advance(latest);
  }

  /// A sender-pays parcel: the rider confirms taking the fare before leaving.
  Future<bool> _confirmCashAtPickup(RiderJob job) async {
    final amount =
        JobFormat.money(job.collectAmount ?? 0, currency: job.currency);
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: RiderColors.surface,
        title: Text(l10n.parcelCollectCashTitle(amount)),
        content: Text(l10n.parcelCollectCashBody),
        actions: [
          TextButton(
              onPressed: () => AppNav.pop(false), child: Text(l10n.onbCancel)),
          TextButton(
              onPressed: () => AppNav.pop(true),
              child: Text(l10n.parcelCollectCashConfirm)),
        ],
      ),
    );
    return confirmed == true;
  }

  Future<void> arrivedAtPickup() async {
    final current = job;
    if (current == null) return;
    await state.arrivedAtPickup(current);
  }

  /// "Couldn't deliver" at the door: pick why; the order goes back.
  Future<void> couldntDeliver() async {
    final current = job;
    if (current == null) return;
    final result = await FailedDeliverySheet.show(current);
    if (result == null) return;
    await state.deliveryFailed(current,
        reason: result.reason, note: result.note);
  }

  /// Back at the store with an undelivered order: confirm, and the job ends.
  Future<void> returnedToStore() async {
    final current = job;
    if (current == null) return;
    if (await state.returnedToStore(current)) {
      AppNav.popToMain();
      RiderState.toast(l10n.flowReturnedToast(current.number));
    }
  }

  Future<void> call() async {
    final phone = atStoreLeg ? job?.pickupPhone : job?.dropPhone;
    if (phone == null || phone.isEmpty) {
      RiderState.toast(l10n.flowNoPhone);
      return;
    }
    await launchUrl(Uri(scheme: 'tel', path: phone));
  }

  Future<void> openChat() async {
    final current = job;
    if (current == null || current.isParcel) return;
    chatUnread.value = 0;
    await AppNav.toRiderChat();
    unawaited(refreshChatUnread());
  }

  /// Directions in the rider's navigation app (Google Maps, Waze, Apple
  /// Maps), to the store or the customer.
  Future<void> navigate() async {
    final target = NavTarget(
      lat: atStoreLeg ? job?.pickupLat : job?.dropLat,
      lng: atStoreLeg ? job?.pickupLng : job?.dropLng,
      address: atStoreLeg ? job?.pickupAddress : job?.dropAddress,
    );
    if (target.isEmpty) {
      RiderState.toast(l10n.flowNoLocation);
      return;
    }
    if (!await NavApps.open(target)) RiderState.toast(l10n.navNoApp);
  }

  /// "Problem?" — pick a reason, add a note, tell support.
  Future<void> reportProblem() async {
    final current = job;
    if (current == null) return;
    final result = await IssueSheet.show();
    if (result == null) return;
    final report = await state.reportIssue(current,
        reason: result.reason, note: result.note);
    if (report == null) return;
    final ticketId = report.ticketId;
    if (ticketId == null) {
      RiderState.toast(l10n.issueSent);
      return;
    }
    // Support answers in a ticket: say so, and let the rider follow it.
    final view = await Get.dialog<bool>(AlertDialog(
      backgroundColor: RiderColors.surface,
      title: Text(l10n.issueTicketTitle),
      content: Text(l10n.issueTicketBody),
      actions: [
        TextButton(
            onPressed: () => AppNav.pop(false),
            child: Text(l10n.issueTicketLater)),
        TextButton(
            onPressed: () => AppNav.pop(true),
            child: Text(l10n.issueTicketView)),
      ],
    ));
    if (view == true) await AppNav.toSupportTicket(ticketId);
  }

  /// Hands the job back to the pool; only before pickup. The sheet asks
  /// why and doubles as the confirmation (with its own warning).
  Future<void> giveUp() async {
    final current = job;
    if (current == null || !current.beforePickup) return;
    final result = await IssueSheet.show(giveUp: true);
    if (result == null) return;
    final confirmed = await Get.dialog<bool>(AlertDialog(
      backgroundColor: RiderColors.surface,
      title: Text(l10n.flowGiveUpTitle),
      content: Text(l10n.flowGiveUpBody),
      actions: [
        TextButton(
            onPressed: () => AppNav.pop(false), child: Text(l10n.flowKeepJob)),
        TextButton(
            onPressed: () => AppNav.pop(true),
            child: Text(l10n.flowGiveUpConfirm,
                style: TextStyle(color: RiderColors.danger))),
      ],
    ));
    if (confirmed != true) return;
    if (await state.unassign(current,
        reason: result.reason, note: result.note)) {
      AppNav.popToMain();
      RiderState.toast(l10n.flowGaveUp);
    }
  }

  @override
  void onClose() {
    _cancelWatch?.dispose();
    _stageWatch?.dispose();
    _chatWatch?.dispose();
    _lifecycle?.dispose();
    _clock?.cancel();
    _stopChatPoll();
    super.onClose();
  }
}
