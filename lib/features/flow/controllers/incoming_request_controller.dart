import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/device/lock_screen.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/notifications/job_ringer.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/state/job_offers.dart';
import '../../../core/state/rider_state.dart';
import '../widgets/decline_offer_dialog.dart';

/// Where an offer on screen stands. Only [open] accepts input; every other
/// state is final (the screen is closing) except [accepting], which goes
/// back to [open] when the accept can be retried.
enum OfferPhase { open, accepting, accepted, closed }

/// One offer on screen with a countdown. A fresh controller comes with each
/// request route, so the timer always starts full for the job being shown —
/// [window] seconds, cut short when the offer's push said it expires sooner
/// (JobOffers). The offer dying elsewhere (taken by another rider, expired,
/// support removed it) closes the screen with the reason.
///
/// The screen can never get stuck: every way out (accepted, taken by someone
/// else, declined, expired, the job vanished from the pool) ends in [_close],
/// which pops this route with the navigator itself — `Get.back()` would only
/// dismiss a visible toast — and shows the reason *after* the pop.
class IncomingRequestController extends GetxController {
  IncomingRequestController({RiderState? state, JobRinger? ringer})
      : _state = state,
        _ringer = ringer;

  /// The default countdown (seconds); [total] is this offer's.
  static const window = 30;

  final RiderState? _state;
  final JobRinger? _ringer;

  final seconds = window.obs;

  /// This offer's countdown length in seconds (≤ [window]).
  int total = window;
  final phase = OfferPhase.open.obs;
  Timer? _timer;
  Worker? _poolWatch;

  /// The offer this screen was opened for; later changes to the focused job
  /// (accepting it, another push) don't swap it underneath the rider.
  late final RiderJob? job;

  RiderState get state => _state ?? Get.find<RiderState>();
  JobRinger get ringer => _ringer ?? JobRinger.instance;

  bool get isOpen => phase.value == OfferPhase.open;

  /// Cash jobs can't be taken once the rider is holding too much cash.
  bool get blockedByCashCap => job != null && state.overCashCap(job!);

  /// Holding the most jobs allowed: accepting is refused until one is done.
  bool get blockedByJobLimit => state.atJobLimit;

  @override
  void onInit() {
    super.onInit();
    job = state.focused.value;
    final current = job;
    total = current == null
        ? window
        : state.offers.window(current.id).inSeconds.clamp(1, window);
    seconds.value = total;
    _startTimer();
    // Opened by a new-job push: ring like an incoming call until answered
    // (never past the offer's expiry).
    if (current != null && state.ringFor == current.id) {
      state.ringFor = null;
      unawaited(ringer.start(current.id,
          expiresAt: DateTime.now().add(Duration(seconds: total))));
    }
    // Someone else took it while the rider was looking (or support removed
    // it, it expired, or the rider went offline).
    _poolWatch = ever<List<RiderJob>>(state.available, (pool) {
      final current = job;
      if (current == null || !isOpen) return;
      if (!pool.any((j) => j.id == current.id) &&
          !state.active.any((j) => j.id == current.id)) {
        _close(goneMessage(current.id));
      }
    });
    _removeOfferListener = state.offers.addListener((offer) {
      final current = job;
      if (current == null || offer.jobId != current.id || !isOpen) return;
      if (offer.state == OfferState.taken ||
          offer.state == OfferState.expired) {
        _close(goneMessage(current.id));
      }
    });
    // The rider tapped Accept / Decline on the offer notification.
    final intent = state.requestIntent;
    state.requestIntent = null;
    if (current != null && intent != null) {
      Future<void>.delayed(Duration.zero, () => _runIntent(intent));
    }
  }

  VoidCallback? _removeOfferListener;

  /// Why the offer went away, for the toast after the screen closes.
  String goneMessage(int jobId) => state.offerGoneMessage(jobId);

  Future<void> _runIntent(RequestIntent intent) async {
    if (!isOpen) return;
    switch (intent) {
      case RequestIntent.accept:
        await accept();
      case RequestIntent.decline:
        await confirmDecline();
    }
  }

  /// Decline from the notification: soft (skip) or permanent, asked first.
  Future<void> confirmDecline() async {
    final current = job;
    if (current == null || !isOpen) return;
    final choice = await DeclineOfferDialog.show(current);
    if (!isOpen) return;
    switch (choice) {
      case DeclineChoice.skip:
        decline(reason: 'expired');
      case DeclineChoice.decline:
        decline();
      case null:
        break;
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  /// One countdown second. At zero the offer counts as *missed* (shown
  /// again later if still free), not declined.
  void tick() {
    if (!isOpen) return;
    if (seconds.value > 1) {
      seconds.value--;
    } else {
      decline(reason: 'expired');
    }
  }

  Future<void> accept() async {
    final current = job;
    if (current == null || !isOpen) return;
    if (blockedByJobLimit) {
      _close(l10n.jobMaxActive(state.maxActiveJobs));
      return;
    }
    if (blockedByCashCap) {
      RiderState.toast(l10n.jobCashCapReached);
      return;
    }
    phase.value = OfferPhase.accepting;
    _timer?.cancel();
    unawaited(ringer.stop());
    final outcome = await state.accept(current);
    switch (outcome.result) {
      case AcceptResult.accepted:
        phase.value = OfferPhase.accepted;
        _dispose();
        // Replaces this screen; AppNav keeps its stack in step.
        await AppNav.toDeliveryFlow();
      case AcceptResult.gone:
      case AcceptResult.blocked:
        _close(outcome.message);
      case AcceptResult.failed:
      case AcceptResult.busy:
        // Still on offer — let the rider retry with the time that's left.
        phase.value = OfferPhase.open;
        if (outcome.message != null) RiderState.toast(outcome.message!);
        if (seconds.value > 1) {
          _startTimer();
        } else {
          decline(reason: 'expired');
        }
    }
  }

  void decline({String? reason}) {
    final current = job;
    if (!isOpen) return;
    // Close first so the pool watcher doesn't read our own removal as
    // "taken by someone else".
    _close(null);
    if (current != null) state.decline(current, reason: reason);
  }

  void _close(String? message) {
    if (phase.value == OfferPhase.closed) return;
    phase.value = OfferPhase.closed;
    _dispose();
    AppNav.popIfTop(AppRoutes.incomingRequest);
    if (message != null) RiderState.toast(message);
  }

  void _dispose() {
    _timer?.cancel();
    _poolWatch?.dispose();
    _poolWatch = null;
    _removeOfferListener?.call();
    _removeOfferListener = null;
    unawaited(ringer.stop());
    // Opened over the lock screen by an offer alert: not any more.
    unawaited(LockScreen.release());
  }

  @override
  void onClose() {
    // Closed by the system back button: stop the ring and the timer.
    _dispose();
    super.onClose();
  }
}
