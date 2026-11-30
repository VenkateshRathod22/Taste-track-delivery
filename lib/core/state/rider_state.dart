import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_config_controller.dart';
import '../data/rider_repository.dart';
import '../device/rider_watchdog.dart';
import '../i18n/l10n.dart';
import '../location/location_reporter.dart';
import '../models/cash_ledger.dart';
import '../models/rider_earnings.dart';
import '../models/rider_job.dart';
import '../models/rider_profile.dart';
import '../navigation/app_nav.dart';
import '../network/api_exception.dart';
import '../notifications/job_ringer.dart';
import '../notifications/offer_alerts.dart';
import '../routes/app_routes.dart';
import '../theme/rider_colors.dart';
import 'job_offers.dart';
import 'rider_errors.dart';

/// What happened when the rider tried to accept an offer.
enum AcceptResult {
  accepted,

  /// Someone else took it, or the server says this rider can't have it
  /// (out of area, cash cap, unpaid, offline). It's been removed from the
  /// list; the request screen closes.
  gone,

  /// The rider can't take it *right now* (holding the most jobs allowed):
  /// the request screen closes but the job stays listed.
  blocked,

  /// Network or server trouble — the offer is still there to retry.
  failed,

  /// Another action is still running; nothing was sent.
  busy,
}

/// The result of [RiderState.accept] and the sentence to show for it. The
/// caller shows [message] *after* closing its screen.
class AcceptOutcome {
  const AcceptOutcome(this.result, [this.message]);

  final AcceptResult result;
  final String? message;
}

/// What a notification button asked the request screen to do once open.
enum RequestIntent { accept, decline }

/// A problem report the server accepted. Orders and parcels open a support
/// ticket for it ([ticketId]) so the rider can follow the replies; an older
/// server only alerted ops (no ticket).
class IssueReport {
  const IssueReport({this.ticketId});

  final int? ticketId;
}

/// A delivery photo already uploaded for one job, so a retry after a failed
/// "delivered" call sends the same path instead of uploading again.
class _UploadedProof {
  const _UploadedProof(this.filePath, this.url);

  final String filePath;
  final String url;
}

/// The rider's live state, shared by every screen: their profile and online
/// status, the jobs they're carrying, the jobs on offer, and today's money.
///
/// While online it heartbeats every `heartbeat_seconds` (also from the
/// background, kept alive by [LocationReporter]'s idle mode) and polls the
/// pool every [pollInterval] while the app is in the foreground. Coming back
/// to the app refreshes everything; being switched offline by the server is
/// never silent ([offlineNotice]).
class RiderState extends GetxService with WidgetsBindingObserver {
  RiderState(
      {RiderRepository? repository,
      LocationReporter? location,
      JobRinger? ringer,
      JobOffers? offers,
      RiderWatchdog? watchdog})
      : _repo = repository ?? RiderRepository(),
        _ringer = ringer,
        _watchdog = watchdog,
        offers = offers ?? JobOffers() {
    _location = location ?? LocationReporter(_repo);
  }

  final RiderRepository _repo;
  late final LocationReporter _location;
  final JobRinger? _ringer;
  final RiderWatchdog? _watchdog;

  JobRinger get ringer => _ringer ?? JobRinger.instance;
  RiderWatchdog get watchdog => _watchdog ?? RiderWatchdog.instance;

  /// Every offer pushed to this device and what became of it (live, taken,
  /// expired, …): the request screen, the ring and the offer notification
  /// all follow it.
  final JobOffers offers;

  final profile = Rxn<RiderProfile>();
  final active = <RiderJob>[].obs;
  final available = <RiderJob>[].obs;
  final earnings = const RiderEarnings().obs;
  final loadingJobs = false.obs;
  final busy = false.obs;

  /// Load failures, so screens show an error with retry instead of a fake
  /// "nothing here" or a row of zeros.
  final profileError = false.obs;
  final activeError = false.obs;
  final availableError = false.obs;
  final earningsError = false.obs;

  /// Whether [earnings] holds real numbers from the server yet.
  final earningsLoaded = false.obs;

  /// Cash in hand and the cap, for blocking cash jobs over the limit.
  final cash = Rxn<CashLedger>();

  /// Bumped after every completed delivery so lists can refresh.
  final deliveredCount = 0.obs;

  /// The job a flow screen (request, delivery, proof) is showing.
  final focused = Rxn<RiderJob>();

  /// Set when the server switched the rider offline (no heartbeat, or
  /// support) — the dashboard explains it until dismissed or back online.
  final offlineNotice = Rxn<RiderOfflineReason>();

  /// The job the next request screen should ring for (opened by a push).
  int? ringFor;

  /// What the next request screen should do as soon as it opens (the rider
  /// tapped Accept / Decline on the offer notification).
  RequestIntent? requestIntent;

  /// Bumped by every customer chat message pushed to this device; the
  /// delivery screen's chat badge refreshes at once instead of waiting
  /// for its poll. [lastChatOrder]: the order it was about.
  final chatSignal = 0.obs;
  int? lastChatOrder;

  /// Declined (or removed by support): never shown again on this device.
  final Set<int> _declined = {};

  /// Missed offers (countdown ran out): hidden until the time given, then
  /// offered again if still free — the server does the same.
  final Map<int, DateTime> _missedUntil = {};

  /// Jobs this device finished or gave back; a poll that started before the
  /// server caught up must not bring them back.
  final Set<int> _finished = {};
  final Map<int, _UploadedProof> _proofs = {};
  Timer? _poll;
  Timer? _heartbeat;
  Timer? _offerSweep;
  Timer? _poolRefresh;
  VoidCallback? _removeOfferListener;
  bool _foreground = true;
  bool _observing = false;
  DateTime? _lastResumeRefresh;

  /// Every refresh takes a ticket; only the newest one may write, and only if
  /// no mutation (accept, advance, deliver…) happened while it was in flight.
  int _refreshSeq = 0;
  int _mutationSeq = 0;

  static const pollInterval = Duration(seconds: 20);

  /// While the realtime feed is up (RiderRealtimeService) pool and job
  /// changes arrive at once; the poll only backs it up.
  static const livePollInterval = Duration(seconds: 60);
  bool _realtimeLive = false;
  Duration? _pollEvery;

  /// RiderRealtimeService reports the socket going up or down.
  void setRealtimeLive(bool live) {
    if (_realtimeLive == live) return;
    _realtimeLive = live;
    _syncPolling();
  }

  /// Same as the server's cooldown for a missed offer.
  @visibleForTesting
  static Duration missedCooldown = const Duration(minutes: 3);

  static const _offlineAckKey = 'rider.offline_notice_ack';

  /// Tests replace the snackbar with this.
  static void Function(String message)? toastHook;

  RiderRepository get repository => _repo;
  LocationReporter get location => _location;
  bool get isOnline => profile.value?.isOnline ?? false;

  /// Jobs still on the road (not delivered, not cancelled).
  List<RiderJob> get carrying => active
      .where((j) =>
          j.stage != RiderStage.delivered && j.stage != RiderStage.cancelled)
      .toList();

  /// Most jobs one rider may hold (server setting); 0 = no limit.
  int get maxActiveJobs => profile.value?.maxActiveJobs ?? 0;

  /// Holding the most jobs allowed: new offers can't be accepted.
  bool get atJobLimit => maxActiveJobs > 0 && carrying.length >= maxActiveJobs;

  /// Whether the app is on screen (not backgrounded).
  bool get isForeground => _foreground;

  @override
  void onInit() {
    super.onInit();
    try {
      WidgetsBinding.instance.addObserver(this);
      _observing = true;
    } catch (_) {
      // No binding (plain unit tests).
    }
    _removeOfferListener = offers.addListener(_onOfferChanged);
  }

  // ------------------------------------------------------------- offers
  //
  // Hooks for every source of offer news — FCM pushes (NotificationService),
  // the background isolate's relay and the realtime client:
  //   * [onNewJobPush]   a new offer (with its expiry) — rings if it can
  //   * [onJobTaken]     another rider took it
  //   * [onOfferExpired] the server withdrew it for this rider
  //   * [onPoolChanged]  "the zone pool changed" — refetches the pool
  //   * [onJobCancelled] / [onJobUnassigned] / [onJobAssigned] (below)
  //   * [onChatMessage]  a customer chat message on a held job

  /// An offer stopped being live: nothing may keep ringing for it.
  void _onOfferChanged(JobOffer offer) {
    if (offer.isLive) {
      _scheduleOfferSweep();
      return;
    }
    if (ringFor == offer.jobId) ringFor = null;
    unawaited(ringer.stop(jobId: offer.jobId));
    unawaited(OfferAlerts.instance.cancel(offer.jobId));
    unawaited(OfferAlerts.forget(offer.jobId));
    if (offer.state == OfferState.taken || offer.state == OfferState.expired) {
      _mutationSeq++;
      available.removeWhere((j) => j.id == offer.jobId);
    }
    _scheduleOfferSweep();
  }

  /// Expires live offers on time (their expiry came with the push).
  void _scheduleOfferSweep() {
    _offerSweep?.cancel();
    _offerSweep = null;
    final next = offers.nextExpiry;
    if (next == null) return;
    var wait = next.difference(offers.now);
    if (wait.isNegative) wait = Duration.zero;
    _offerSweep = Timer(wait + const Duration(milliseconds: 50), () {
      _offerSweep = null;
      if (offers.sweep().isNotEmpty) unawaited(refreshJobs());
      _scheduleOfferSweep();
    });
  }

  /// Another rider took [jobId] (`order_taken` push, realtime "job taken").
  /// It leaves the pool at once; a request screen showing it closes with
  /// "taken by another rider", and its ring / notification stop.
  ///
  /// [cancelled]: the server's `order_taken` with `reason: cancelled` — the
  /// job was cancelled before anyone took it ("no longer available").
  void onJobTaken(int jobId, {bool cancelled = false}) {
    if (cancelled) _cancelledOffers.add(jobId);
    offers.markTaken(jobId);
    _mutationSeq++;
    available.removeWhere((j) => j.id == jobId);
    unawaited(ringer.stop(jobId: jobId));
    unawaited(OfferAlerts.instance.cancel(jobId));
    _schedulePoolRefresh();
  }

  final Set<int> _cancelledOffers = {};

  /// Why an offer is no longer available, for the rider.
  String offerGoneMessage(int jobId) => switch (offers.stateOf(jobId)) {
        OfferState.taken => _cancelledOffers.contains(jobId)
            ? l10n.jobNoLongerAvailable
            : l10n.jobTakenByOther,
        OfferState.expired => l10n.offerExpiredToast,
        _ => l10n.jobNoLongerAvailable,
      };

  /// The server withdrew [jobId] for this rider (its offer expired).
  void onOfferExpired(int jobId) {
    offers.receive(jobId, expiresAt: offers.now);
    _schedulePoolRefresh();
  }

  /// The zone's pool changed (realtime): refetch it, coalescing bursts.
  void onPoolChanged() => _schedulePoolRefresh();

  void _schedulePoolRefresh() {
    _poolRefresh?.cancel();
    _poolRefresh = Timer(const Duration(milliseconds: 400), () {
      _poolRefresh = null;
      unawaited(refreshJobs());
    });
  }

  /// A customer wrote in [orderId]'s chat.
  void onChatMessage(int? orderId) {
    lastChatOrder = orderId;
    chatSignal.value++;
  }

  /// Support sent the rider back to the customer (failed attempt retried).
  Future<void> onRetryDelivery(int? jobId) async {
    await refreshJobs();
    final job =
        jobId == null ? null : active.firstWhereOrNull((j) => j.id == jobId);
    toast(l10n.flowRetryDelivery);
    if (job != null && AppNav.topRoute == AppRoutes.main) openJob(job);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _foreground = true;
        unawaited(onResume());
      case AppLifecycleState.paused || AppLifecycleState.hidden:
        _foreground = false;
        // The 20 s pool poll is for a rider looking at the screen; the
        // heartbeat (kept alive by the location service) carries on.
        _syncPolling();
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  /// Back in the app: everything may be stale (online flag, jobs, offers).
  Future<void> onResume() async {
    _syncPolling();
    unawaited(_location.reconcile());
    unawaited(LocationReporter.refreshStatus());
    if (profile.value == null) return;
    final last = _lastResumeRefresh;
    if (last != null &&
        DateTime.now().difference(last) < const Duration(seconds: 3)) {
      return;
    }
    _lastResumeRefresh = DateTime.now();
    await refreshAll();
  }

  Future<RiderProfile> loadProfile() async {
    try {
      final previous = profile.value;
      final next = await _repo.profile();
      profile.value = next;
      profileError.value = false;
      _noticeOfflineChange(previous, next);
      // Online server-side (also right after a cold start or a killed
      // process): bring the online service and the watchdog back.
      if (next.isOnline != previous?.isOnline) _track();
      _syncWatchdog();
      // Moved to another market: currency and number format follow.
      if (previous != null &&
          previous.marketCurrency != null &&
          next.marketCurrency != previous.marketCurrency &&
          Get.isRegistered<AppConfigController>()) {
        unawaited(Get.find<AppConfigController>().refresh());
      }
      _syncPolling();
      return next;
    } catch (_) {
      profileError.value = true;
      rethrow;
    }
  }

  /// Everything the home tabs show, in parallel.
  Future<void> refreshAll() async {
    await Future.wait([
      loadProfile().then((_) {}).catchError((_) {}),
      refreshJobs(),
      refreshEarnings(),
    ]);
  }

  bool _hiddenFromPool(int id) {
    if (_declined.contains(id) || _finished.contains(id)) return true;
    final until = _missedUntil[id];
    if (until == null) return false;
    if (DateTime.now().isBefore(until)) return true;
    _missedUntil.remove(id);
    return false;
  }

  Future<void> refreshJobs() async {
    final ticket = ++_refreshSeq;
    final mutationAtStart = _mutationSeq;
    bool current() => ticket == _refreshSeq && mutationAtStart == _mutationSeq;

    loadingJobs.value = true;
    try {
      final canSeePool = isOnline && (profile.value?.isApproved ?? false);
      final results = await Future.wait<Object?>([
        _repo.active().then<Object?>((v) => v, onError: (Object e) => e),
        canSeePool
            ? _repo
                .available()
                .then<Object?>((v) => v, onError: (Object e) => e)
            : Future<Object?>.value(const <RiderJob>[]),
      ]);
      if (!current()) return;

      final activeResult = results[0];
      if (activeResult is List<RiderJob>) {
        active.assignAll(activeResult.where((j) => !_finished.contains(j.id)));
        activeError.value = false;
      } else {
        activeError.value = true;
      }

      final poolResult = results[1];
      if (poolResult is List<RiderJob>) {
        final carryingIds = active.map((j) => j.id).toSet();
        available.assignAll(poolResult.where((job) =>
            !_hiddenFromPool(job.id) && !carryingIds.contains(job.id)));
        availableError.value = false;
      } else {
        availableError.value = true;
        final status =
            poolResult is ApiException ? poolResult.statusCode : null;
        // 403: suspended or no longer approved; 409: the server has us
        // offline. Either way the pool is off-limits until the profile says
        // otherwise (and loadProfile explains an unexpected offline).
        if (status == 403 || status == 409) {
          available.clear();
          availableError.value = false;
          unawaited(loadProfile().then((_) {}).catchError((_) {}));
        }
      }

      await _refreshFocused(current);
      if (!current()) return;
      _track();
      _syncPolling();
    } finally {
      if (ticket == _refreshSeq) loadingJobs.value = false;
    }
  }

  /// Keeps the job on a flow screen fresh, including when it's been
  /// cancelled or taken away (it then drops out of the active list).
  Future<void> _refreshFocused(bool Function() current) async {
    final job = focused.value;
    if (job == null || job.isOffer) return;
    final fresh = active.firstWhereOrNull((j) => j.id == job.id);
    if (fresh != null) {
      _announceRetry(job, fresh);
      focused.value = fresh;
      return;
    }
    if (job.isDelivered || job.isCancelled || _finished.contains(job.id)) {
      return;
    }
    try {
      final latest = await _repo.job(job.id);
      if (!current() || focused.value?.id != job.id) return;
      // Back in the pool as an offer: it was taken off this rider.
      focused.value =
          latest.isOffer ? job.cancelled(RiderJobEnd.unassigned) : latest;
    } on ApiException catch (error) {
      if (!current() || focused.value?.id != job.id) return;
      // 404/403: no longer this rider's job.
      if (error.statusCode == 404 || error.statusCode == 403) {
        focused.value = job.cancelled(RiderJobEnd.unassigned);
      }
    } catch (_) {
      // Offline — try again next poll.
    }
  }

  /// Support sent the rider back to the customer after a failed attempt.
  void _announceRetry(RiderJob before, RiderJob after) {
    if (before.stage == RiderStage.returning &&
        (after.stage == RiderStage.toCustomer ||
            after.stage == RiderStage.pickedUp)) {
      toast(l10n.flowRetryDelivery);
    }
  }

  /// A `rider_job_cancelled` push (or anything else that says a job is off).
  /// False when this device already knew (e.g. the rider closed it).
  Future<bool> onJobCancelled(int jobId) =>
      _dropJob(jobId, RiderJobEnd.cancelled);

  /// A `rider_job_unassigned` push: support took the job off this rider.
  /// Gone from every list, a flow screen showing it says so, and it's
  /// never offered back on this device (the server excludes it too).
  Future<bool> onJobUnassigned(int jobId) =>
      _dropJob(jobId, RiderJobEnd.unassigned);

  Future<bool> _dropJob(int jobId, RiderJobEnd reason) async {
    final known = _finished.contains(jobId);
    _mutationSeq++;
    if (reason == RiderJobEnd.unassigned) {
      _declined.add(jobId);
      _missedUntil.remove(jobId);
    }
    if (ringFor == jobId) ringFor = null;
    available.removeWhere((j) => j.id == jobId);
    final job = active.firstWhereOrNull((j) => j.id == jobId) ??
        (focused.value?.id == jobId ? focused.value : null);
    active.removeWhere((j) => j.id == jobId);
    if (job != null && focused.value?.id == jobId) {
      focused.value = job.cancelled(reason);
    }
    _track();
    await refreshJobs();
    return !known;
  }

  /// A `rider_job_assigned` push: support gave this rider a job directly.
  /// Returns the job once it's in the active list.
  Future<RiderJob?> onJobAssigned(int jobId) async {
    offers.forget(jobId);
    unawaited(OfferAlerts.instance.cancel(jobId));
    _declined.remove(jobId);
    _finished.remove(jobId);
    await refreshJobs();
    return active.firstWhereOrNull((j) => j.id == jobId);
  }

  Future<void> refreshEarnings() async {
    await Future.wait([
      () async {
        try {
          earnings.value = await _repo.earnings();
          earningsLoaded.value = true;
          earningsError.value = false;
        } catch (_) {
          earningsError.value = true;
        }
      }(),
      refreshCash(),
    ]);
  }

  Future<void> refreshCash() async {
    try {
      cash.value = await _repo.cash();
    } catch (_) {
      // The cash screen has its own error state; this is only for the cap.
    }
  }

  /// Cash in hand, preferring the ledger (it has the cap) over earnings.
  double get cashHeld => cash.value?.held ?? earnings.value.cashHeld;

  /// Whether accepting [job] would take the rider over the cash cap.
  bool overCashCap(RiderJob job) {
    if (!job.isCod) return false;
    final amount = job.collectAmount ?? 0;
    final ledger = cash.value;
    if (ledger != null) return ledger.wouldExceedCap(amount);
    final cap = earnings.value.cashCap;
    return cap != null && cap > 0 && earnings.value.cashHeld + amount > cap;
  }

  /// Whether [at] falls on today's date in the rider's market — the same
  /// "today" as the server's earnings (not the phone's timezone).
  bool isMarketToday(DateTime? at, {DateTime? now}) {
    if (at == null) return false;
    final offset = profile.value?.utcOffsetMinutes;
    final reference = now ?? DateTime.now();
    if (offset == null) {
      final local = at.toLocal();
      final today = reference.toLocal();
      return local.year == today.year &&
          local.month == today.month &&
          local.day == today.day;
    }
    final shift = Duration(minutes: offset);
    final day = at.toUtc().add(shift);
    final today = reference.toUtc().add(shift);
    return day.year == today.year &&
        day.month == today.month &&
        day.day == today.day;
  }

  /// Flips online/offline. Going offline with a job on the road asks first —
  /// the job keeps going (and keeps updating) either way. The readiness
  /// checklist before going online lives in DashboardController.
  Future<void> toggleOnline() async {
    if (busy.value) return;
    var current = profile.value;
    if (current == null) {
      // The profile never loaded; try again rather than doing nothing.
      busy.value = true;
      try {
        current = await loadProfile();
      } catch (error) {
        showError(error);
        return;
      } finally {
        busy.value = false;
      }
    }
    if (current.isOnline && carrying.isNotEmpty) {
      final confirmed = await Get.dialog<bool>(
        AlertDialog(
          backgroundColor: RiderColors.surface,
          title: Text(l10n.dashOfflineActiveTitle),
          content: Text(l10n.dashOfflineActiveBody(carrying.length)),
          actions: [
            TextButton(
                onPressed: () => AppNav.pop(false),
                child: Text(l10n.dashStayOnline)),
            TextButton(
                onPressed: () => AppNav.pop(true),
                child: Text(l10n.dashGoOffline,
                    style: TextStyle(color: RiderColors.danger))),
          ],
        ),
      );
      if (confirmed != true) return;
    }
    await setOnline(!current.isOnline);
  }

  Future<void> setOnline(bool online) async {
    if (busy.value) return;
    busy.value = true;
    try {
      profile.value = await _repo.setOnline(online);
      _mutationSeq++;
      _syncWatchdog();
      if (online) offlineNotice.value = null;
      if (!isOnline) available.clear();
      _track();
      _syncPolling();
      await refreshJobs();
    } catch (error) {
      showError(error);
    } finally {
      busy.value = false;
    }
  }

  /// Passes on an offer. Hidden at once; the server is told so it isn't
  /// offered again. [reason] `expired` (the countdown ran out) is a miss,
  /// not a no: the job comes back after [missedCooldown] if still free.
  void decline(RiderJob job, {String? reason}) {
    if (reason == 'expired') {
      _missedUntil[job.id] = DateTime.now().add(missedCooldown);
      offers.markMissed(job.id);
    } else {
      _declined.add(job.id);
      _missedUntil.remove(job.id);
      offers.markDeclined(job.id);
    }
    if (ringFor == job.id) ringFor = null;
    available.removeWhere((j) => j.id == job.id);
    unawaited(_repo
        .decline(job.id, reason: reason)
        .then((_) {}, onError: (Object _) {}));
  }

  /// Opens the request screen for a job from a push or the list. [ring]:
  /// opened by a new-job push, so the screen rings until answered.
  Future<void> openRequest(int jobId,
      {bool ring = false, RequestIntent? intent}) async {
    unawaited(OfferAlerts.instance.cancel(jobId));
    // Taken by someone else or expired: an old push never brings it back.
    final offerState = offers.stateOf(jobId);
    if (offerState == OfferState.taken || offerState == OfferState.expired) {
      final mine = active.firstWhereOrNull((j) => j.id == jobId);
      if (mine != null) {
        openJob(mine);
      } else {
        toast(offerGoneMessage(jobId));
      }
      return;
    }
    // Taken away by support or declined: an old push never brings it back.
    if (_declined.contains(jobId)) {
      final mine = active.firstWhereOrNull((j) => j.id == jobId);
      if (mine != null) {
        openJob(mine);
      } else {
        toast(l10n.jobNoLongerAvailable);
      }
      return;
    }
    var job = available.firstWhereOrNull((j) => j.id == jobId);
    if (job == null) {
      await refreshJobs();
      job = available.firstWhereOrNull((j) => j.id == jobId);
    }
    if (job != null) {
      ringFor = ring ? jobId : null;
      requestIntent = intent;
      focused.value = job;
      AppNav.toIncomingRequest();
      return;
    }
    // Already ours (accepted on another screen) → straight to the trip.
    final mine = active.firstWhereOrNull((j) => j.id == jobId);
    if (mine != null) {
      openJob(mine);
      return;
    }
    // Offline riders aren't shown the pool: say why rather than "gone".
    toast(isOnline ? l10n.jobNoLongerAvailable : l10n.jobGoOnlineToAccept);
  }

  /// A new-job push arrived while the app is open: show the request full
  /// screen (ringing) unless the rider is busy with something it would
  /// interrupt, can't take it, or another request is already up.
  ///
  /// Also true when the offer is already dead (taken, expired): there's
  /// nothing to show, not even a tray notice.
  Future<bool> onNewJobPush(int? jobId,
      {DateTime? expiresAt, String? kind, String? attempt}) async {
    if (jobId != null) {
      final offer = offers.receive(jobId,
          expiresAt: expiresAt, kind: kind, attempt: attempt);
      if (offer.isLive) _cancelledOffers.remove(jobId);
      if (!offer.isLive) {
        unawaited(refreshJobs());
        return true;
      }
    }
    if (jobId == null || !isOnline || atJobLimit || busy.value) {
      unawaited(refreshJobs());
      return false;
    }
    const interruptible = {
      AppRoutes.main,
      AppRoutes.deliveryFlow,
      AppRoutes.batchRoute,
      AppRoutes.cashLedger,
      AppRoutes.riderPayouts,
    };
    if (!_foreground || !interruptible.contains(AppNav.topRoute)) {
      unawaited(refreshJobs());
      return false;
    }
    await refreshJobs();
    final job = available.firstWhereOrNull((j) => j.id == jobId);
    if (job == null && !offers.isLive(jobId)) return true;
    if (job == null ||
        overCashCap(job) ||
        !interruptible.contains(AppNav.topRoute)) {
      return false;
    }
    await openRequest(jobId, ring: true);
    return true;
  }

  void openJob(RiderJob job) {
    focused.value = job;
    AppNav.toDeliveryFlow();
  }

  Future<AcceptOutcome> accept(RiderJob job) async {
    if (busy.value) return const AcceptOutcome(AcceptResult.busy);
    if (atJobLimit) {
      return AcceptOutcome(
          AcceptResult.blocked, l10n.jobMaxActive(maxActiveJobs));
    }
    if (overCashCap(job)) {
      return AcceptOutcome(AcceptResult.failed, l10n.jobCashCapReached);
    }
    busy.value = true;
    try {
      final claimed = await _repo.accept(job.id);
      _mutationSeq++;
      offers.markAccepted(job.id);
      _missedUntil.remove(job.id);
      available.removeWhere((j) => j.id == job.id);
      active.removeWhere((j) => j.id == claimed.id);
      active.add(claimed);
      focused.value = claimed;
      _track();
      _syncPolling();
      unawaited(refreshJobs());
      unawaited(loadProfile().then((_) {}).catchError((_) {}));
      return const AcceptOutcome(AcceptResult.accepted);
    } on ApiException catch (error) {
      final message = RiderErrors.message(error, action: RiderAction.accept);
      if (error.code == 'max_active_jobs') {
        // Our count was stale; the server knows best.
        unawaited(refreshJobs());
        unawaited(loadProfile().then((_) {}).catchError((_) {}));
        return AcceptOutcome(AcceptResult.blocked, message);
      }
      // 422: taken by someone else, no longer available, out of area, unpaid
      // or over the cash cap — this rider can't have it. 404: gone. 409: the
      // server has the rider offline, so the pool is closed to them.
      if (error.statusCode == 422 ||
          error.statusCode == 404 ||
          error.statusCode == 409) {
        _mutationSeq++;
        available.removeWhere((j) => j.id == job.id);
        if (error.code == 'order_taken') offers.markTaken(job.id);
        if (error.code == 'cash_cap_reached') unawaited(refreshCash());
        if (error.statusCode == 409) {
          unawaited(loadProfile().then((_) {}).catchError((_) {}));
        }
        return AcceptOutcome(AcceptResult.gone, message);
      }
      return AcceptOutcome(AcceptResult.failed, message);
    } catch (error) {
      return AcceptOutcome(AcceptResult.failed, RiderErrors.message(error));
    } finally {
      busy.value = false;
    }
  }

  /// Moves the focused job one step along the trip. [cashCollected]: the
  /// rider confirmed taking a sender-pays parcel's fare at pickup.
  Future<void> advance(RiderJob job, {bool cashCollected = false}) async {
    if (busy.value) return;
    busy.value = true;
    try {
      final next = switch (job.stage) {
        RiderStage.assigned => await _repo.headingToPickup(job.id),
        RiderStage.toStore =>
          await _repo.pickedUp(job.id, cashCollected: cashCollected),
        RiderStage.pickedUp => await _repo.onTheWay(job.id),
        RiderStage.toCustomer => await _repo.arrivedAtDropoff(job.id),
        RiderStage.atCustomer ||
        RiderStage.returning ||
        RiderStage.delivered ||
        RiderStage.cancelled =>
          job,
      };
      _mutationSeq++;
      _replace(next);
    } catch (error) {
      showError(error);
      // The server may know something we don't (cancelled, already moved
      // on) — show what it says rather than our stale copy.
      _mutationSeq++;
      await _refetch(job);
    } finally {
      busy.value = false;
    }
  }

  /// Tells the store and customer the rider is waiting at the pickup.
  Future<void> arrivedAtPickup(RiderJob job) async {
    if (busy.value) return;
    busy.value = true;
    try {
      final next = await _repo.arrivedAtPickup(job.id);
      _mutationSeq++;
      _replace(next);
    } catch (error) {
      showError(error);
      await _refetch(job);
    } finally {
      busy.value = false;
    }
  }

  /// "Arrived at drop-off": the customer is told, the doorstep wait starts.
  Future<bool> arrivedAtDropoff(RiderJob job) async {
    if (busy.value) return false;
    busy.value = true;
    try {
      final next = await _repo.arrivedAtDropoff(job.id);
      _mutationSeq++;
      _replace(next);
      return true;
    } catch (error) {
      showError(error);
      await _refetch(job);
      return false;
    } finally {
      busy.value = false;
    }
  }

  /// The order couldn't be handed over; it goes back to the store.
  Future<bool> deliveryFailed(RiderJob job,
      {required String reason, String? note}) async {
    if (busy.value) return false;
    busy.value = true;
    try {
      final next =
          await _repo.deliveryFailed(job.id, reason: reason, note: note);
      _mutationSeq++;
      _replace(next);
      return true;
    } catch (error) {
      showError(error);
      await _refetch(job);
      return false;
    } finally {
      busy.value = false;
    }
  }

  /// Back at the store after a failed delivery: the job ends (cancelled).
  Future<bool> returnedToStore(RiderJob job) async {
    if (busy.value) return false;
    busy.value = true;
    try {
      await _repo.returnedToStore(job.id);
      _mutationSeq++;
      _finished.add(job.id);
      active.removeWhere((j) => j.id == job.id);
      if (focused.value?.id == job.id) focused.value = null;
      _track();
      unawaited(refreshJobs());
      unawaited(loadProfile().then((_) {}).catchError((_) {}));
      return true;
    } catch (error) {
      showError(error);
      await _refetch(job);
      return false;
    } finally {
      busy.value = false;
    }
  }

  /// Reports a problem; null when it failed (the error was shown).
  Future<IssueReport?> reportIssue(RiderJob job,
      {required String reason, String? note}) async {
    if (busy.value) return null;
    busy.value = true;
    try {
      final ticketId =
          await _repo.reportIssue(job.id, reason: reason, note: note);
      _mutationSeq++;
      await _refetch(job);
      return IssueReport(ticketId: ticketId);
    } catch (error) {
      showError(error);
      return null;
    } finally {
      busy.value = false;
    }
  }

  /// Gives a job back before pickup; it returns to the pool for others.
  Future<bool> unassign(RiderJob job,
      {required String reason, String? note}) async {
    if (busy.value) return false;
    busy.value = true;
    try {
      await _repo.unassign(job.id, reason: reason, note: note);
      _mutationSeq++;
      _finished.add(job.id);
      _declined.add(job.id);
      active.removeWhere((j) => j.id == job.id);
      if (focused.value?.id == job.id) focused.value = null;
      _track();
      unawaited(refreshJobs());
      return true;
    } catch (error) {
      showError(error);
      await _refetch(job);
      return false;
    } finally {
      busy.value = false;
    }
  }

  /// Completes the delivery. The proof photo is uploaded once per photo: a
  /// retry after a failed request (timeout, 422) reuses the uploaded path.
  Future<bool> deliver(RiderJob job,
      {File? proof, required bool cashCollected}) async {
    if (busy.value) return false;
    busy.value = true;
    try {
      String? proofUrl;
      if (proof != null) {
        final cached = _proofs[job.id];
        if (cached != null && cached.filePath == proof.path) {
          proofUrl = cached.url;
        } else {
          proofUrl = await _repo.uploadProof(proof);
          _proofs[job.id] = _UploadedProof(proof.path, proofUrl);
        }
      }
      await _repo.deliver(job.id,
          proofUrl: proofUrl, cashCollected: cashCollected);
      _mutationSeq++;
      _proofs.remove(job.id);
      _finished.add(job.id);
      active.removeWhere((j) => j.id == job.id);
      focused.value = null;
      deliveredCount.value++;
      _track();
      await Future.wait([refreshJobs(), refreshEarnings()]);
      unawaited(loadProfile().then((_) {}).catchError((_) {}));
      return true;
    } catch (error) {
      showError(error, action: RiderAction.deliver);
      _mutationSeq++;
      await _refetch(job);
      return false;
    } finally {
      busy.value = false;
    }
  }

  /// Fetches one job after a failed action; a 404 means it's not ours any
  /// more.
  Future<void> _refetch(RiderJob job) async {
    try {
      final latest = await _repo.job(job.id);
      _replace(latest.isOffer ? job.cancelled(RiderJobEnd.unassigned) : latest);
    } on ApiException catch (error) {
      if (error.statusCode == 404 || error.statusCode == 403) {
        active.removeWhere((j) => j.id == job.id);
        if (focused.value?.id == job.id) {
          focused.value = job.cancelled(RiderJobEnd.unassigned);
        }
      }
    } catch (_) {}
  }

  // ------------------------------------------------------- offline notice

  /// The server switched the rider offline (heartbeat timeout, support):
  /// say so instead of flipping the toggle silently. Shown once per
  /// switch-off, also after a cold start.
  void _noticeOfflineChange(RiderProfile? previous, RiderProfile next) {
    if (next.isOnline) {
      offlineNotice.value = null;
      return;
    }
    final reason = next.offlineReason;
    if (!next.offlineNotByChoice || reason == null) {
      if (reason == RiderOfflineReason.self) offlineNotice.value = null;
      return;
    }
    final at = next.offlineAt;
    // Old news after a day.
    if (at != null &&
        DateTime.now().difference(at) > const Duration(hours: 24)) {
      return;
    }
    unawaited(() async {
      if (at != null && await _offlineAcknowledged(at)) return;
      offlineNotice.value = reason;
      // Mid-session: also a toast, since the rider may be on another tab.
      if (previous?.isOnline ?? false) {
        toast(reason == RiderOfflineReason.forced
            ? l10n.offlineForcedBody
            : l10n.offlineTakenTitle);
      }
    }());
  }

  Future<bool> _offlineAcknowledged(DateTime at) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_offlineAckKey) == at.toUtc().toIso8601String();
    } catch (_) {
      return false;
    }
  }

  /// The rider closed the offline banner.
  Future<void> dismissOfflineNotice() async {
    offlineNotice.value = null;
    final at = profile.value?.offlineAt;
    if (at == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_offlineAckKey, at.toUtc().toIso8601String());
    } catch (_) {}
  }

  // ------------------------------------------------------------- lifecycle

  void reset() {
    _poll?.cancel();
    _poll = null;
    _heartbeat?.cancel();
    _heartbeat = null;
    _offerSweep?.cancel();
    _offerSweep = null;
    _poolRefresh?.cancel();
    _poolRefresh = null;
    _location.stop();
    offers.clear();
    _cancelledOffers.clear();
    requestIntent = null;
    unawaited(ringer.stop());
    unawaited(OfferAlerts.instance.cancelAll());
    unawaited(watchdog.setOnline(false));
    _refreshSeq++;
    _mutationSeq++;
    profile.value = null;
    active.clear();
    available.clear();
    focused.value = null;
    earnings.value = const RiderEarnings();
    earningsLoaded.value = false;
    cash.value = null;
    profileError.value = false;
    activeError.value = false;
    availableError.value = false;
    earningsError.value = false;
    offlineNotice.value = null;
    ringFor = null;
    _declined.clear();
    _missedUntil.clear();
    _finished.clear();
    _proofs.clear();
  }

  void _replace(RiderJob job) {
    final index = active.indexWhere((j) => j.id == job.id);
    if (job.isCancelled || job.isDelivered) {
      if (index >= 0) active.removeAt(index);
    } else if (index >= 0) {
      active[index] = job;
    }
    if (focused.value?.id == job.id) focused.value = job;
    _track();
  }

  /// Location: tracking while carrying, a low-power keep-alive while
  /// online, nothing otherwise.
  void _track() {
    unawaited(_location.track(carrying.map((j) => j.id).toList(),
        online: isOnline && (profile.value?.isApproved ?? false)));
  }

  /// Tells the native watchdog whether the rider is online, so it can bring
  /// the app back if the OS kills it mid-shift (Android).
  void _syncWatchdog() {
    final current = profile.value;
    if (current == null) return;
    unawaited(watchdog.setOnline(current.isOnline && current.isApproved,
        heartbeatSeconds: current.heartbeatSeconds));
  }

  /// Polls while online (or while a job is on the road, so cancellations
  /// and store updates still arrive) and the app is in the foreground;
  /// heartbeats while online, foreground or not.
  void _syncPolling() {
    final shouldPoll = _foreground && (isOnline || carrying.isNotEmpty);
    if (shouldPoll) {
      final every = _realtimeLive ? livePollInterval : pollInterval;
      if (_poll == null || _pollEvery != every) {
        _poll?.cancel();
        _pollEvery = every;
        _poll = Timer.periodic(every, (_) => refreshJobs());
      }
    } else {
      _poll?.cancel();
      _poll = null;
    }
    if (isOnline) {
      _heartbeat ??= Timer.periodic(
          Duration(
              seconds: (profile.value?.heartbeatSeconds ?? 60).clamp(15, 300)),
          (_) => _beat());
    } else {
      _heartbeat?.cancel();
      _heartbeat = null;
    }
  }

  Future<void> _beat() async {
    try {
      final position = _location.latest;
      final beat = await _repo.heartbeat(
          lat: position?.latitude,
          lng: position?.longitude,
          heading: position?.heading);
      if (beat.isOnline) unawaited(watchdog.beat());
      if (!beat.isOnline && isOnline) {
        // The server switched us off (e.g. after a long signal gap).
        await loadProfile();
        _track();
      }
    } catch (_) {
      // A missed beat is fine; the server allows many.
    }
  }

  static void showError(Object error,
      {RiderAction action = RiderAction.generic}) {
    toast(RiderErrors.message(error, action: action));
  }

  static void toast(String message) {
    final hook = toastHook;
    if (hook != null) {
      hook(message);
      return;
    }
    RapidToast.show(message);
  }

  @override
  void onClose() {
    if (_observing) WidgetsBinding.instance.removeObserver(this);
    _removeOfferListener?.call();
    _poll?.cancel();
    _heartbeat?.cancel();
    _offerSweep?.cancel();
    _poolRefresh?.cancel();
    _location.stop();
    super.onClose();
  }
}
