import 'package:flutter/foundation.dart';

/// Where one offer to this rider stands. Only [live] may ring, show a
/// request screen or be accepted.
enum OfferState {
  /// On offer, not past its expiry.
  live,

  /// This rider took it.
  accepted,

  /// The rider said no (never offered again on this device).
  declined,

  /// The countdown ran out or the rider skipped it: may be offered again.
  missed,

  /// Another rider took it (`order_taken` push / realtime / accept 422).
  taken,

  /// Past the expiry the server put on the offer push.
  expired,
}

/// One offer the server pushed (or the realtime pool announced).
class JobOffer {
  JobOffer(
      {required this.jobId,
      required this.receivedAt,
      this.expiresAt,
      this.kind,
      this.attempt,
      this.state = OfferState.live});

  /// Job key: order id, or a parcel's negated id (RiderJob.id).
  final int jobId;
  final DateTime receivedAt;

  /// From the push (`expires_at` / `expires_in`); null = no server expiry.
  DateTime? expiresAt;

  /// `order` | `parcel` (push `job_kind`).
  final String? kind;

  /// The server's fan-out id (push `attempt`): a job handed back and
  /// offered again comes with a new one.
  String? attempt;
  OfferState state;

  /// When it stopped being live.
  DateTime? closedAt;

  bool get isLive => state == OfferState.live;

  @override
  String toString() => 'JobOffer($jobId, $state, expires $expiresAt)';
}

/// Every offer this device knows about and what became of it — the offer
/// state machine behind the request screen, the ring and the background
/// offer notification:
///
/// ```
///             receive()
///   (none) ─────────────▶ live ──accept──▶ accepted
///                          │ ├──decline──▶ declined   (final)
///                          │ ├──miss─────▶ missed ──receive()──▶ live
///                          │ ├──taken────▶ taken ──receive() of a new
///                          │ │                        attempt──▶ live
///                          │ └──expiry───▶ expired ──receive() with a
///                          │                          later expiry──▶ live
/// ```
///
/// A push that arrives late (after "taken", or already past its expiry)
/// never brings an offer back; a new fan-out of the same job (handed back by
/// the rider who took it — a new `attempt`) does. Listeners ([addListener]) hear every change
/// so the ring and notifications stop the moment an offer dies.
class JobOffers {
  JobOffers({DateTime Function()? clock}) : _now = clock ?? DateTime.now;

  final DateTime Function() _now;
  final Map<int, JobOffer> _offers = {};
  final List<void Function(JobOffer offer)> _listeners = [];

  /// The request screen's countdown when the server gives no expiry.
  static const defaultWindow = Duration(seconds: 30);

  /// Closed offers are forgotten after this.
  static const _keepClosed = Duration(hours: 2);

  DateTime get now => _now();

  /// Called with the offer after every state change. Returns a remover.
  VoidCallback addListener(void Function(JobOffer offer) listener) {
    _listeners.add(listener);
    return () => _listeners.remove(listener);
  }

  JobOffer? operator [](int jobId) => _offers[jobId];

  OfferState? stateOf(int jobId) {
    _expireIfDue(jobId);
    return _offers[jobId]?.state;
  }

  /// Whether [jobId] may ring / be shown / be accepted. Unknown offers (seen
  /// only in the pool list) count as live.
  bool isLive(int jobId) {
    final state = stateOf(jobId);
    return state == null || state == OfferState.live;
  }

  /// Taken by someone else or expired: anything about it is stale.
  bool isDead(int jobId) {
    final state = stateOf(jobId);
    return state == OfferState.taken ||
        state == OfferState.expired ||
        state == OfferState.declined;
  }

  /// Time left before the offer's server expiry; null when it has none.
  Duration? remaining(int jobId) {
    final expires = _offers[jobId]?.expiresAt;
    if (expires == null) return null;
    final left = expires.difference(_now());
    return left.isNegative ? Duration.zero : left;
  }

  /// The request screen's countdown for [jobId]: [defaultWindow], cut short
  /// by the offer's expiry. At least one second so the screen can open and
  /// close cleanly.
  Duration window(int jobId) {
    final left = remaining(jobId);
    if (left == null || left >= defaultWindow) return defaultWindow;
    return left < const Duration(seconds: 1)
        ? const Duration(seconds: 1)
        : left;
  }

  /// A new-job push (or realtime "new offer"). Returns the offer as it now
  /// stands — check [JobOffer.isLive] before ringing.
  JobOffer receive(int jobId,
      {DateTime? expiresAt, String? kind, String? attempt}) {
    _prune();
    final existing = _offers[jobId];
    final now = _now();
    final pastDue = expiresAt != null && !expiresAt.isAfter(now);
    if (existing != null) {
      switch (existing.state) {
        case OfferState.declined || OfferState.accepted:
          // Already refused / ours.
          return existing;
        case OfferState.taken:
          // A late copy of the old offer: still gone. A new fan-out (the
          // job was handed back) is a new offer.
          if (pastDue || !_isNewAttempt(existing, attempt, now)) {
            return existing;
          }
          break;
        case OfferState.live:
          if (expiresAt != null) existing.expiresAt = expiresAt;
          existing.attempt ??= attempt;
          _expireIfDue(jobId);
          return existing;
        case OfferState.missed || OfferState.expired:
          // Offered again (after the miss cooldown) unless this push is old
          // or a repeat of the same fan-out.
          if (pastDue || (attempt != null && attempt == existing.attempt)) {
            return existing;
          }
          break;
      }
    }
    final offer = JobOffer(
        jobId: jobId,
        receivedAt: now,
        expiresAt: expiresAt,
        kind: kind,
        attempt: attempt,
        state: pastDue ? OfferState.expired : OfferState.live);
    if (pastDue) offer.closedAt = now;
    _offers[jobId] = offer;
    _notify(offer);
    return offer;
  }

  /// Whether [attempt] is a different fan-out than the one [offer] was
  /// closed on. Without a recorded attempt (the "taken" signal came first)
  /// only a push some seconds later counts, so an out-of-order copy of the
  /// original offer can't revive it.
  bool _isNewAttempt(JobOffer offer, String? attempt, DateTime now) {
    if (attempt == null || attempt.isEmpty || attempt == offer.attempt) {
      return false;
    }
    if (offer.attempt != null) return true;
    final closed = offer.closedAt;
    return closed == null || now.difference(closed) > const Duration(seconds: 10);
  }

  /// Another rider took it. True when it was live here (worth telling the
  /// rider / closing screens).
  bool markTaken(int jobId) => _close(jobId, OfferState.taken,
      from: const {OfferState.live, OfferState.missed, OfferState.expired},
      create: true);

  bool markAccepted(int jobId) => _close(jobId, OfferState.accepted,
      from: const {
        OfferState.live,
        OfferState.missed,
        OfferState.expired,
        OfferState.taken
      },
      create: true);

  bool markDeclined(int jobId) => _close(jobId, OfferState.declined,
      from: const {OfferState.live, OfferState.missed, OfferState.expired},
      create: true);

  bool markMissed(int jobId) => _close(jobId, OfferState.missed,
      from: const {OfferState.live}, create: true);

  /// Support assigned the job to this rider directly: whatever happened to
  /// the offer before, it's theirs now.
  void forget(int jobId) => _offers.remove(jobId);

  /// Marks every live offer past its expiry as expired; returns those ids.
  List<int> sweep() {
    final expired = <int>[];
    for (final id in _offers.keys.toList()) {
      if (_expireIfDue(id)) expired.add(id);
    }
    return expired;
  }

  /// The soonest expiry among live offers (to schedule the next [sweep]).
  DateTime? get nextExpiry {
    DateTime? soonest;
    for (final offer in _offers.values) {
      final at = offer.expiresAt;
      if (!offer.isLive || at == null) continue;
      if (soonest == null || at.isBefore(soonest)) soonest = at;
    }
    return soonest;
  }

  void clear() => _offers.clear();

  bool _expireIfDue(int jobId) {
    final offer = _offers[jobId];
    final at = offer?.expiresAt;
    if (offer == null || !offer.isLive || at == null) return false;
    if (at.isAfter(_now())) return false;
    offer.state = OfferState.expired;
    offer.closedAt = _now();
    _notify(offer);
    return true;
  }

  bool _close(int jobId, OfferState to,
      {required Set<OfferState> from, bool create = false}) {
    _expireIfDue(jobId);
    final offer = _offers[jobId];
    if (offer == null) {
      if (!create) return false;
      final made = JobOffer(jobId: jobId, receivedAt: _now(), state: to)
        ..closedAt = _now();
      _offers[jobId] = made;
      _notify(made);
      return false;
    }
    if (offer.state == to || !from.contains(offer.state)) return false;
    final wasLive = offer.isLive;
    offer.state = to;
    offer.closedAt = _now();
    _notify(offer);
    return wasLive;
  }

  void _notify(JobOffer offer) {
    for (final listener in List.of(_listeners)) {
      try {
        listener(offer);
      } catch (error) {
        debugPrint('offer listener: $error');
      }
    }
  }

  void _prune() {
    final cutoff = _now().subtract(_keepClosed);
    _offers.removeWhere((_, offer) =>
        !offer.isLive && (offer.closedAt ?? offer.receivedAt).isBefore(cutoff));
  }
}
