import 'dart:async';
import 'dart:io';

import '../i18n/l10n.dart';
import '../network/api_exception.dart';

/// Where an error happened, when the same server code needs different words
/// (an unpaid order at accept vs. at the doorstep).
enum RiderAction { generic, accept, deliver }

/// The rider-facing sentence for an error: our own localised copy for the
/// server codes we know, else the server's (Accept-Language) sentence.
abstract final class RiderErrors {
  static String message(Object error,
      {RiderAction action = RiderAction.generic}) {
    if (error is SocketException || error is TimeoutException) {
      return l10n.errorOffline;
    }
    if (error is! ApiException) return l10n.errorGeneric;
    final max = error.data['max_active_jobs'];
    final wait = doorstepMinutes(error);
    return switch (error.code) {
      'order_taken' => l10n.jobTakenByOther,
      'order_unavailable' => l10n.jobNoLongerAvailable,
      'out_of_area' => l10n.jobOutOfArea,
      'cash_cap_reached' => l10n.jobCashCapReached,
      'max_active_jobs' => l10n.jobMaxActive(max is num ? max.toInt() : 1),
      'order_unpaid' =>
        action == RiderAction.deliver ? l10n.podUnpaid : l10n.jobUnpaidAccept,
      'cash_not_confirmed' => l10n.podCashNotConfirmed,
      'rider_offline' => l10n.jobGoOnlineToAccept,
      'arrive_first' => l10n.errArriveFirst,
      'doorstep_wait' when wait != null => l10n.errDoorstepWait(wait),
      'order_closed' => l10n.errOrderClosed,
      'return_not_allowed' => l10n.errReturnNotAllowed,
      'unassign_not_allowed' => l10n.errUnassignNotAllowed,
      'zone_required' => l10n.errZoneRequired,
      'invalid_state' || 'status_changed' => l10n.errJobChanged,
      _ => error.message,
    };
  }

  /// `doorstep_wait`: whole minutes left (from `retry_after` seconds, or
  /// the 429-style Retry-After), at least 1; null when the server didn't say.
  static int? doorstepMinutes(ApiException error) {
    if (error.code != 'doorstep_wait') return null;
    final raw = error.data['retry_after'];
    final seconds = raw is num
        ? raw.toInt()
        : int.tryParse('${raw ?? ''}') ?? error.retryAfter?.inSeconds;
    if (seconds == null) return null;
    return seconds <= 60 ? 1 : (seconds / 60).ceil();
  }
}
