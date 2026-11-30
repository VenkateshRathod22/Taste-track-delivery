import 'dart:io';

import 'package:rapidmart_realtime/rapidmart_realtime.dart' show ClientMessageId;

import '../models/cash_ledger.dart';
import '../models/rider_chat.dart';
import '../models/rider_earnings.dart';
import '../models/rider_job.dart';
import '../models/rider_profile.dart';
import '../network/api_client.dart';
import '../network/api_exception.dart';

/// Every rider endpoint in one place.
class RiderRepository {
  RiderRepository({ApiClient? api}) : _api = api ?? ApiClient();

  final ApiClient _api;

  RiderProfile _profile(Map<String, dynamic> response) =>
      RiderProfile.fromJson(Map<String, dynamic>.from(response['data'] as Map));

  RiderJob _job(Map<String, dynamic> response) =>
      RiderJob.fromJson(Map<String, dynamic>.from(response['data'] as Map));

  List<RiderJob> _jobs(Map<String, dynamic> response) =>
      (response['data'] as List? ?? const [])
          .map((e) => RiderJob.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(growable: false);

  // Profile & onboarding ------------------------------------------------------

  Future<RiderProfile> profile() async =>
      _profile(await _api.get('/api/rider/profile'));

  Future<RiderProfile> updateProfile(Map<String, dynamic> body) async =>
      _profile(await _api.patch('/api/rider/profile', body: body));

  Future<RiderProfile> uploadDocument(String type, File file) async {
    final url = await _api.upload(file, folder: 'rider-documents');
    return _profile(await _api
        .post('/api/rider/documents', body: {'type': type, 'file_url': url}));
  }

  Future<RiderProfile> savePayout({
    required String method,
    required String accountHolder,
    required String provider,
    required String accountNumber,
  }) async =>
      _profile(await _api.post('/api/rider/payout', body: {
        'method': method,
        'account_holder': accountHolder,
        'provider': provider,
        'account_number': accountNumber,
      }));

  Future<RiderProfile> submit() async =>
      _profile(await _api.post('/api/rider/onboarding/submit'));

  Future<RiderProfile> setOnline(bool online) async =>
      _profile(await _api.patch('/api/rider/status', body: {'online': online}));

  /// The online check-in (every `heartbeat_seconds`, also from the
  /// background). Says whether the server still has the rider online.
  Future<RiderHeartbeat> heartbeat(
          {double? lat, double? lng, double? heading}) async =>
      RiderHeartbeat.fromJson(
          Map<String, dynamic>.from((await _api.post('/api/rider/heartbeat',
              body: lat == null || lng == null
                  ? null
                  : {
                      'lat': lat,
                      'lng': lng,
                      if (heading != null && heading >= 0) 'heading': heading,
                    }))['data'] as Map));

  /// Withdraws an open zone change request.
  Future<RiderProfile> cancelZoneChange() async =>
      _profile(await _api.delete('/api/rider/zone-change'));

  // Jobs ------------------------------------------------------------------------

  /// Where a job's actions go: orders at `/api/rider/orders/{id}`, parcels
  /// (negative job keys, see [RiderJob.id]) at `/api/rider/parcels/{id}`.
  static String jobPath(int id) =>
      id < 0 ? '/api/rider/parcels/${-id}' : '/api/rider/orders/$id';

  /// Parcel lists are an addition: a server without them (404) or a hiccup
  /// on that call must never hide the order jobs.
  Future<Map<String, dynamic>?> _parcels(String path,
      {Map<String, String>? query}) async {
    try {
      return await _api.get(path, query: query);
    } on ApiException catch (error) {
      if (error.statusCode == 404) return null;
      rethrow;
    }
  }

  /// The dispatch pool as reduced offers — no customer contact until
  /// accepted. Orders and parcels, oldest first.
  Future<List<RiderJob>> available() async {
    final results = await Future.wait([
      _api.get('/api/rider/orders/available'),
      _parcels('/api/rider/parcels/available').catchError((Object _) => null),
    ]);
    List<RiderJob> offers(Map<String, dynamic>? response) =>
        (response?['data'] as List? ?? const [])
            .map((e) => RiderJob.fromJson(Map<String, dynamic>.from(e as Map),
                offer: true))
            .toList();
    return [...offers(results[0]), ...offers(results[1])];
  }

  /// Jobs the rider holds. A parcel-endpoint hiccup (timeout, 500) only
  /// drops the parcels from this refresh — never the order jobs, which
  /// would mark the whole list as failed.
  Future<List<RiderJob>> active() async {
    final results = await Future.wait([
      _api.get('/api/rider/orders/active'),
      _parcels('/api/rider/parcels/active').catchError((Object _) => null),
    ]);
    return [
      ..._jobs(results[0]!),
      if (results[1] != null) ..._jobs(results[1]!),
    ];
  }

  /// One page of finished orders (including ones cancelled or returned
  /// while held), newest first.
  Future<RiderJobPage> orderHistory({int page = 1}) =>
      _historyPage('/api/rider/orders/history', page, required: true);

  /// One page of finished parcels; an empty last page when the server has
  /// no parcel endpoint or it fails (orders must still show).
  Future<RiderJobPage> parcelHistory({int page = 1}) =>
      _historyPage('/api/rider/parcels/history', page, required: false);

  Future<RiderJobPage> _historyPage(String path, int page,
      {required bool required}) async {
    final query = {'page': '$page', 'include_cancelled': '1'};
    Map<String, dynamic>? response;
    if (required) {
      response = await _api.get(path, query: query);
    } else {
      try {
        response = await _parcels(path, query: query);
      } catch (_) {
        response = null;
      }
    }
    if (response == null) {
      return RiderJobPage(jobs: const [], page: page, lastPage: page);
    }
    final jobs = _jobs(response);
    final meta =
        Map<String, dynamic>.from(response['meta'] as Map? ?? const {});
    // Without meta, a full page of 20 suggests there may be more.
    final last = (meta['last_page'] as num?)?.toInt() ??
        (jobs.length < 20 ? page : page + 1);
    return RiderJobPage(jobs: jobs, page: page, lastPage: last);
  }

  /// Orders and parcels merged newest first, page by page (see
  /// [RiderHistoryPager]).
  RiderHistoryPager historyPager() => RiderHistoryPager(
      orders: (page) => orderHistory(page: page),
      parcels: (page) => parcelHistory(page: page));

  Future<RiderJob> job(int id) async => _job(await _api.get(jobPath(id)));

  Future<RiderJob> accept(int id) async =>
      _job(await _api.post('${jobPath(id)}/accept'));

  Future<RiderJob> headingToPickup(int id) async =>
      _job(await _api.patch('${jobPath(id)}/heading-to-pickup'));

  /// Collected. A sender-pays parcel needs [cashCollected] (the rider took
  /// the fare from the sender).
  Future<RiderJob> pickedUp(int id, {bool cashCollected = false}) async =>
      _job(await _api.patch('${jobPath(id)}/picked-up',
          body: cashCollected ? {'cash_collected': true} : null));

  Future<RiderJob> onTheWay(int id) async =>
      _job(await _api.patch('${jobPath(id)}/on-the-way'));

  /// Optional step: the rider is at the store waiting for the order.
  Future<RiderJob> arrivedAtPickup(int id) async =>
      _job(await _api.patch('${jobPath(id)}/arrived-at-pickup'));

  /// "I've arrived" at the customer's door; starts the doorstep wait.
  Future<RiderJob> arrivedAtDropoff(int id) async =>
      _job(await _api.patch('${jobPath(id)}/arrived-at-dropoff'));

  /// The order couldn't be handed over ([FailedDeliveryReasons]); it goes
  /// back to the store.
  Future<RiderJob> deliveryFailed(int id,
          {required String reason, String? note}) async =>
      _job(await _api.post('${jobPath(id)}/delivery-failed', body: {
        'reason': reason,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      }));

  /// Back at the store after a failed delivery: the job ends.
  Future<RiderJob> returnedToStore(int id) async =>
      _job(await _api.patch('${jobPath(id)}/returned-to-store'));

  /// Passes on an offer so it isn't shown to this rider again (`expired`:
  /// only for a few minutes).
  Future<void> decline(int id, {String? reason}) =>
      _api.post('${jobPath(id)}/decline',
          body: {if (reason != null) 'reason': reason});

  /// Reports a problem on a job (see [issueReasons]). Returns the support
  /// ticket the server opened for it (so the rider can follow replies), or
  /// null from a server that only alerts ops.
  Future<int?> reportIssue(int id,
      {required String reason, String? note}) async {
    final response = await _api.post('${jobPath(id)}/issue', body: {
      'reason': reason,
      if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
    });
    return issueTicketId(response);
  }

  /// `data.ticket_id`, `data.support_ticket_id` or `data.ticket.id`.
  static int? issueTicketId(Map<String, dynamic>? response) {
    final data = response?['data'];
    if (data is! Map) return null;
    int? read(Object? v) => v is num ? v.toInt() : int.tryParse('${v ?? ''}');
    final ticket = data['ticket'];
    return read(data['ticket_id']) ??
        read(data['support_ticket_id']) ??
        (ticket is Map ? read(ticket['id']) : null);
  }

  static const issueReasons = [
    'customer_unreachable',
    'wrong_address',
    'store_closed',
    'order_not_ready_long',
    'vehicle_problem',
    'other',
  ];

  /// Gives a job back to the pool; only allowed before pickup. Takes a
  /// reason from [issueReasons].
  Future<void> unassign(int id, {required String reason, String? note}) =>
      _api.post('${jobPath(id)}/unassign', body: {
        'reason': reason,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      });

  /// Uploads a delivery photo; returns what `deliver` takes as `proofUrl`.
  Future<String> uploadProof(File proof) =>
      _api.upload(proof, folder: 'delivery-proof');

  /// Completes the delivery. [proofUrl] is an [uploadProof] result, so a
  /// retry after a failed request doesn't upload the photo again.
  Future<RiderJob> deliver(int id,
          {String? proofUrl, bool cashCollected = false}) async =>
      _job(await _api.patch('${jobPath(id)}/delivered', body: {
        if (proofUrl != null) 'proof_url': proofUrl,
        'cash_collected': cashCollected,
      }));

  Future<void> reportLocation(int id, double lat, double lng,
          {double? heading}) =>
      _api.post(
        '${jobPath(id)}/location',
        body: {
          'lat': lat,
          'lng': lng,
          if (heading != null && heading >= 0) 'heading': heading
        },
      );

  // Money -----------------------------------------------------------------------

  Future<RiderEarnings> earnings() async =>
      RiderEarnings.fromJson(Map<String, dynamic>.from(
          (await _api.get('/api/rider/earnings'))['data'] as Map));

  Future<CashLedger> cash({int page = 1}) async {
    final response =
        await _api.get('/api/rider/cash', query: {'page': '$page'});
    return CashLedger.fromJson(
        Map<String, dynamic>.from(response['data'] as Map),
        meta: response['meta'] is Map
            ? Map<String, dynamic>.from(response['meta'] as Map)
            : null);
  }

  Future<RiderPayoutPage> payouts({int page = 1}) async {
    final response =
        await _api.get('/api/rider/payouts', query: {'page': '$page'});
    final meta =
        Map<String, dynamic>.from(response['meta'] as Map? ?? const {});
    final payouts = (response['data'] as List? ?? const [])
        .map((e) => RiderPayout.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
    return RiderPayoutPage(
      payouts: payouts,
      page: (meta['current_page'] as num?)?.toInt() ?? page,
      lastPage: (meta['last_page'] as num?)?.toInt() ?? page,
    );
  }

  // Chat with the customer ------------------------------------------------------

  RiderChat _chat(Map<String, dynamic> response) =>
      RiderChat.fromJson(Map<String, dynamic>.from(response['data'] as Map));

  /// Unread customer messages per order id (`unread_count` on the
  /// conversation list) — the chat badge on the delivery screen.
  Future<Map<int, int>> chatUnread() async {
    final response = await _api.get('/api/rider/chat/conversations');
    final unread = <int, int>{};
    for (final row in response['data'] as List? ?? const []) {
      if (row is! Map) continue;
      final order = (row['order_id'] as num?)?.toInt();
      final count = (row['unread_count'] as num?)?.toInt() ?? 0;
      if (order != null) unread[order] = (unread[order] ?? 0) + count;
    }
    return unread;
  }

  /// Opens (or creates) the conversation for one of the rider's jobs.
  Future<RiderChat> chatForOrder(int orderId) async =>
      _chat(await _api.get('/api/rider/chat/orders/$orderId'));

  /// Messages after [afterId]; marks the conversation read.
  Future<RiderChat> chat(int conversationId, {int? afterId}) async =>
      _chat(await _api.get('/api/rider/chat/conversations/$conversationId',
          query: {if (afterId != null) 'after_id': '$afterId'}));

  /// Sends with an idempotency key and retries once when the reply was lost
  /// (network error, 5xx): the server returns the stored message instead of
  /// saving it twice, so the customer never sees a duplicate.
  Future<RiderChatMessage> sendChat(int conversationId, String body,
      {String? clientMessageId}) async {
    final key = clientMessageId ?? ClientMessageId.generate();
    Future<Map<String, dynamic>> post() => _api.post(
        '/api/rider/chat/conversations/$conversationId/messages',
        body: {'body': body, 'client_message_id': key});
    Map<String, dynamic> response;
    try {
      response = await post();
    } on ApiException catch (e) {
      final status = e.statusCode;
      if (status != null && status < 500) rethrow;
      response = await post();
    } catch (_) {
      response = await post();
    }
    return RiderChatMessage.fromJson(
        Map<String, dynamic>.from(response['data'] as Map));
  }

  // Profile extras: zones, payout edits, document attach ----------------------

  /// Zones the rider can pick, limited to their market by the server.
  Future<List<RiderZone>> zones() async {
    final response = await _api.get('/api/rider/zones');
    return (response['data'] as List? ?? const [])
        .map((e) => RiderZone.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
  }

  /// Saves payout details. [accountNumber] may be left out to keep the saved
  /// one when only the holder, provider or method changes.
  Future<RiderProfile> savePayoutDetails({
    required String method,
    required String accountHolder,
    required String provider,
    String? accountNumber,
  }) async =>
      _profile(await _api.post('/api/rider/payout', body: {
        'method': method,
        'account_holder': accountHolder,
        'provider': provider,
        if (accountNumber != null && accountNumber.isNotEmpty)
          'account_number': accountNumber,
      }));

  /// Attaches an already-uploaded file as a document, replacing any earlier
  /// upload of the same type.
  Future<RiderProfile> attachDocument(String type, String fileUrl) async =>
      _profile(await _api.post('/api/rider/documents',
          body: {'type': type, 'file_url': fileUrl}));
}

/// The answer to a heartbeat.
class RiderHeartbeat {
  const RiderHeartbeat(
      {required this.isOnline, this.offlineReason, this.heartbeatSeconds});

  final bool isOnline;
  final RiderOfflineReason? offlineReason;
  final int? heartbeatSeconds;

  factory RiderHeartbeat.fromJson(Map<String, dynamic> json) => RiderHeartbeat(
        isOnline: json['is_online'] as bool? ?? false,
        offlineReason: RiderOfflineReason.parse(json['offline_reason']),
        heartbeatSeconds: (json['heartbeat_seconds'] as num?)?.toInt(),
      );
}

/// Finished orders and parcels as one newest-first list, loaded page by
/// page from two separately paginated endpoints.
///
/// Merging "page N of orders" with "page N of parcels" interleaves wrongly
/// when the lists differ in length or dates (a parcel from last week would
/// sit above today's orders on page 2). The pager instead keeps a buffer
/// per source and only hands out an item once it's certain nothing newer
/// can still come from the other source — that source's buffer has an
/// older item, or it's exhausted — fetching that source's next page when
/// it can't tell yet. Each [next] returns up to [pageSize] items.
class RiderHistoryPager {
  RiderHistoryPager(
      {required this.orders, required this.parcels, this.pageSize = 20});

  final Future<RiderJobPage> Function(int page) orders;
  final Future<RiderJobPage> Function(int page) parcels;
  final int pageSize;

  late final _Source _orders = _Source(orders);
  late final _Source _parcels = _Source(parcels);

  /// Newest first: delivered, else cancelled, else assigned time.
  static DateTime finishedAt(RiderJob job) =>
      job.deliveredAt ?? job.cancelledAt ?? job.assignedAt ?? DateTime(2000);

  bool get hasMore => !_orders.done || !_parcels.done;

  /// The next items in order. A failing order source throws (the list
  /// shows an error with retry); a failing parcel source just ends parcels.
  Future<List<RiderJob>> next() async {
    final out = <RiderJob>[];
    while (out.length < pageSize) {
      // Each source needs a head (or to be finished) before comparing.
      if (_orders.needsFetch) {
        try {
          await _orders.fetch();
        } catch (_) {
          // Hand out what's ready; the error shows on the next call.
          if (out.isNotEmpty) return out;
          rethrow;
        }
      }
      if (_parcels.needsFetch) {
        try {
          await _parcels.fetch();
        } catch (_) {
          _parcels.finish();
        }
      }
      final a = _orders.head;
      final b = _parcels.head;
      if (a == null && b == null) break;
      final takeOrder =
          b == null || (a != null && !finishedAt(a).isBefore(finishedAt(b)));
      out.add(takeOrder ? _orders.take() : _parcels.take());
    }
    return out;
  }
}

class _Source {
  _Source(this._load);

  final Future<RiderJobPage> Function(int page) _load;
  final List<RiderJob> _buffer = [];
  int _page = 0;
  bool _exhausted = false;
  final Set<int> _seen = {};

  bool get done => _exhausted && _buffer.isEmpty;
  bool get needsFetch => _buffer.isEmpty && !_exhausted;
  RiderJob? get head => _buffer.isEmpty ? null : _buffer.first;

  RiderJob take() => _buffer.removeAt(0);

  void finish() => _exhausted = true;

  Future<void> fetch() async {
    final result = await _load(_page + 1);
    _page = result.page;
    // Pages can shift while reading (a delivery lands): skip repeats.
    final fresh = result.jobs.where((j) => _seen.add(j.id)).toList()
      ..sort((x, y) => RiderHistoryPager.finishedAt(y)
          .compareTo(RiderHistoryPager.finishedAt(x)));
    _buffer.addAll(fresh);
    if (!result.hasMore || result.jobs.isEmpty) _exhausted = true;
  }
}
