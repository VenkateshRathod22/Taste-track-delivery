import 'dart:convert';

/// Push kinds (`data.type`) the rider app acts on, and the parsing shared by
/// the foreground handler and the background isolate. Several spellings are
/// accepted where the server contract is new, so a renamed kind still works.
abstract final class PushKinds {
  static const newJob = 'rider_new_job';
  static const jobCancelled = 'rider_job_cancelled';
  static const jobUnassigned = 'rider_job_unassigned';
  static const jobAssigned = 'rider_job_assigned';
  static const statusChanged = 'rider_status_changed';
  static const profileChanged = 'rider_profile_changed';
  static const chatMessage = 'chat_message';
  static const cashSettled = 'rider_cash_settled';

  /// Another rider took an offer this rider was shown (silent signal).
  static const jobTaken = 'rider_job_taken';
  static const _takenKinds = {
    jobTaken,
    'rider_order_taken',
    'rider_offer_taken',
    'order_taken',
    'job_taken',
  };

  /// The offer ran out server-side for this rider.
  static const offerExpired = 'rider_offer_expired';
  static const _expiredKinds = {offerExpired, 'rider_job_expired'};

  /// Support sent the rider back to the customer after a failed attempt.
  static const retryDelivery = 'rider_retry_delivery';
  static const _retryKinds = {
    retryDelivery,
    'rider_delivery_retry',
    'rider_job_retry',
    'rider_retry',
  };

  static bool isOffer(String? type) => type == newJob;

  /// A "taken" signal: one of the taken kinds, or an unknown job kind whose
  /// `reason` says so (kinds with their own handling are left alone).
  static bool isTaken(String? type, [Map<String, dynamic>? data]) {
    if (_takenKinds.contains(type)) return true;
    const handled = {newJob, jobCancelled, jobUnassigned, jobAssigned};
    if (handled.contains(type)) return false;
    final reason = data?['reason']?.toString();
    return (reason == 'order_taken' || reason == 'taken') &&
        data != null &&
        jobKey(data) != null;
  }

  static bool isOfferExpired(String? type) => _expiredKinds.contains(type);

  static bool isRetryDelivery(String? type) => _retryKinds.contains(type);

  static bool isPayout(String? type) =>
      type != null && type.startsWith('rider_payout');

  static bool isDocument(String? type) =>
      type != null && type.startsWith('rider_document');

  static bool isTicket(String? type) =>
      type != null && type.startsWith('support_ticket');

  /// After this push, any ringing offer alert for its job must stop.
  static bool endsOffer(String? type, [Map<String, dynamic>? data]) =>
      isTaken(type, data) ||
      isOfferExpired(type) ||
      type == jobCancelled ||
      type == jobUnassigned ||
      type == jobAssigned;

  /// The job key: an order id, or a parcel as its negated id.
  static int? jobKey(Map<String, dynamic> data) {
    final parcel = int.tryParse(data['parcel_id']?.toString() ?? '');
    final order = int.tryParse(data['order_id']?.toString() ?? '');
    if (order != null) return order;
    if (parcel != null) return -parcel;
    return null;
  }

  /// When the offer stops being worth showing: `expires_at` (ISO 8601), or
  /// `expires_in` seconds from [now].
  static DateTime? expiresAt(Map<String, dynamic> data, {DateTime? now}) {
    for (final key in const ['expires_at', 'offer_expires_at']) {
      final at = DateTime.tryParse(data[key]?.toString() ?? '');
      if (at != null) return at;
    }
    for (final key in const ['expires_in', 'expires_in_seconds', 'ttl']) {
      final seconds = int.tryParse(data[key]?.toString() ?? '');
      if (seconds != null && seconds > 0) {
        return (now ?? DateTime.now()).add(Duration(seconds: seconds));
      }
    }
    return null;
  }

  /// The local-notification payload for an offer alert: the push data with
  /// the offer target and the lock-screen marker (MainActivity).
  static String offerPayload(Map<String, String> data) => jsonEncode({
        ...data,
        'type': data['type'] ?? newJob,
        'target_action': 'offer',
        'lock': '1',
      });
}
