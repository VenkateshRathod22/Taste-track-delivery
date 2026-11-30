/// One delivery as the rider sees it (`RiderOrderResource`): pick up at A,
/// drop at B, regardless of which module the order came from.
///
/// Parcel jobs (`RiderParcelResource`, `kind: parcel`) use the same shape.
/// They are keyed by their **negated** id ([id] < 0, [serverId] > 0) so one
/// int key works for orders and parcels in every list, set and push; the
/// repository sends a negative id to `/api/rider/parcels/{serverId}`.
///
/// Jobs in the dispatch pool arrive as a reduced *offer* ([isOffer]): store
/// name and area, the drop-off area and an approximate distance, but no
/// customer name, phone or exact address. Those only come with the full job
/// once the rider has accepted it.
class RiderJob {
  const RiderJob({
    required this.id,
    required this.number,
    required this.status,
    required this.payout,
    required this.isCod,
    required this.itemCount,
    this.isOffer = false,
    this.statusLabel,
    this.riderStatus,
    this.module,
    this.currency,
    this.distanceKm,
    this.collectAmount,
    this.paymentLabel,
    this.pickupName,
    this.pickupArea,
    this.pickupAddress,
    this.pickupPhone,
    this.pickupLat,
    this.pickupLng,
    this.dropName,
    this.dropLabel,
    this.dropArea,
    this.dropPhone,
    this.dropAddress,
    this.dropLat,
    this.dropLng,
    this.dropNotes,
    this.dropInstructions = const [],
    this.items = const [],
    this.etaMinutes,
    this.readyAt,
    this.deliveredAt,
    this.riderStatusLabel,
    this.placedAt,
    this.assignedAt,
    this.pickedUpAt,
    this.cancelledAt,
    this.proofUrl,
    this.awaitingPayment = false,
    this.arrivedAtDropoffAt,
    this.doorstepWaitMinutes,
    this.waitEndsAt,
    this.deliveryFailedAt,
    this.deliveryFailureReason,
    this.returnedAt,
    this.endReason,
    this.collectAt,
    this.cashCollected = false,
    this.parcelContents,
    this.parcelWeightKg,
    this.pickupNotes,
  });

  /// The job key: the order id, or the negated parcel id.
  final int id;

  /// A parcel (point-to-point courier job) rather than a store order.
  bool get isParcel => id < 0;

  /// The id the server knows: the order id or the parcel id.
  int get serverId => id.abs();

  /// Parcels only: when the cash is collected — `pickup` (the sender pays)
  /// or `dropoff` (the receiver pays); null for prepaid / orders.
  final String? collectAt;

  /// A sender-pays parcel whose cash the rider already confirmed at pickup.
  final bool cashCollected;
  final String? parcelContents;
  final double? parcelWeightKg;
  final String? pickupNotes;

  /// Cash changes hands at the customer's door (cash orders, receiver-pays
  /// parcels) — the delivery screen asks the rider to confirm it.
  bool get collectsAtDoor =>
      isCod && (collectAt == null || collectAt == 'dropoff');

  /// Cash is taken from the sender when collecting a parcel.
  bool get collectsAtPickup => isCod && collectAt == 'pickup' && !cashCollected;
  final String number;
  final String status;
  final String? statusLabel;
  final String? riderStatus;
  final String? module;

  /// ISO currency code of [payout] and [collectAmount]; null on older servers
  /// (the market currency applies).
  final String? currency;
  final double payout;
  final double? distanceKm;
  final bool isCod;
  final double? collectAmount;
  final String? paymentLabel;
  final int itemCount;

  /// A pool offer without customer contact details.
  final bool isOffer;

  final String? pickupName;
  final String? pickupArea;
  final String? pickupAddress;
  final String? pickupPhone;
  final double? pickupLat;
  final double? pickupLng;
  final String? dropName;

  /// The customer's own name for the address ("Home", "Office").
  final String? dropLabel;
  final String? dropArea;
  final String? dropPhone;
  final String? dropAddress;
  final double? dropLat;
  final double? dropLng;
  final String? dropNotes;

  /// Doorstep preferences the customer ticked, labelled in the rider's
  /// language by the server ("Leave at my door").
  final List<String> dropInstructions;
  final List<RiderJobItem> items;
  final int? etaMinutes;
  final DateTime? readyAt;
  final DateTime? deliveredAt;

  /// The server's (localised) name for [riderStatus].
  final String? riderStatusLabel;
  final DateTime? placedAt;
  final DateTime? assignedAt;
  final DateTime? pickedUpAt;
  final DateTime? cancelledAt;

  /// Short-lived signed URL of the delivery photo, on finished jobs.
  final String? proofUrl;

  /// A prepaid order whose payment isn't confirmed: never hand it over.
  final bool awaitingPayment;

  /// When the rider tapped "I've arrived" at the customer's door.
  final DateTime? arrivedAtDropoffAt;

  /// How long to wait for an absent customer (from the server's setting).
  final int? doorstepWaitMinutes;

  /// When a no-show / unreachable customer may be reported.
  final DateTime? waitEndsAt;

  /// The rider couldn't hand the order over; it's going back to the store.
  final DateTime? deliveryFailedAt;
  final String? deliveryFailureReason;
  final DateTime? returnedAt;

  /// Set on this device when a job ends unexpectedly, so the flow screen can
  /// say *why* (cancelled vs. taken away by support). Never from the server.
  final RiderJobEnd? endReason;

  bool get isDelivered => status == 'delivered';

  /// The customer or store called the order off, or it was taken away from
  /// this rider.
  bool get isCancelled =>
      status == 'cancelled' ||
      status == 'rejected' ||
      riderStatus == 'unassigned';

  /// Support took the job off this rider (it wasn't cancelled).
  bool get wasRemovedBySupport => endReason == RiderJobEnd.unassigned;

  /// Closed by this rider as returned to the store after a failed delivery.
  bool get wasReturned => riderStatus == 'returned' || returnedAt != null;

  /// Not yet collected from the store — the only time a rider may give a job
  /// back.
  bool get beforePickup =>
      stage == RiderStage.assigned || stage == RiderStage.toStore;

  bool get atPickup => riderStatus == 'at_pickup';

  /// Collected from the store and not yet finished.
  bool get isCollected =>
      stage == RiderStage.pickedUp ||
      stage == RiderStage.toCustomer ||
      stage == RiderStage.atCustomer ||
      stage == RiderStage.returning;

  /// Where the rider is in the trip — drives the one primary button on the
  /// delivery screen.
  RiderStage get stage {
    if (status == 'delivered') return RiderStage.delivered;
    if (isCancelled) return RiderStage.cancelled;
    if (riderStatus == 'returning_to_store' || deliveryFailedAt != null) {
      return RiderStage.returning;
    }
    if (riderStatus == 'at_dropoff') return RiderStage.atCustomer;
    if (status == 'on_the_way') return RiderStage.toCustomer;
    if (status == 'picked_up') return RiderStage.pickedUp;
    if (riderStatus == 'heading_to_pickup' || riderStatus == 'at_pickup') {
      return RiderStage.toStore;
    }
    return RiderStage.assigned;
  }

  /// Which of the four progress segments the trip is on (0–3).
  int get progressStep => switch (stage) {
        RiderStage.assigned => 0,
        RiderStage.toStore => 1,
        RiderStage.pickedUp => 2,
        RiderStage.toCustomer ||
        RiderStage.atCustomer ||
        RiderStage.returning ||
        RiderStage.delivered =>
          3,
        RiderStage.cancelled => -1,
      };

  /// Whether a no-show / unreachable customer may be reported at [now].
  bool waitOverAt(DateTime now) {
    final ends = waitEndsAt ??
        (arrivedAtDropoffAt?.add(Duration(minutes: doorstepWaitMinutes ?? 5)));
    return ends != null && !now.isBefore(ends);
  }

  /// The store has packed the order and it can be collected.
  bool get isReadyForPickup => status == 'ready';

  /// Where to show the drop-off when the full address isn't known.
  String? get dropSummary => dropAddress ?? dropArea;

  String? get pickupSummary => pickupAddress ?? pickupArea;

  /// The same job marked as no longer this rider's: cancelled, or taken
  /// away by support ([RiderJobEnd.unassigned]).
  RiderJob cancelled([RiderJobEnd reason = RiderJobEnd.cancelled]) => RiderJob(
        id: id,
        number: number,
        status: status == 'rejected' ? status : 'cancelled',
        statusLabel: null,
        riderStatus:
            reason == RiderJobEnd.unassigned ? 'unassigned' : riderStatus,
        module: module,
        currency: currency,
        payout: payout,
        distanceKm: distanceKm,
        isCod: isCod,
        collectAmount: collectAmount,
        paymentLabel: paymentLabel,
        itemCount: itemCount,
        isOffer: isOffer,
        pickupName: pickupName,
        pickupArea: pickupArea,
        pickupAddress: pickupAddress,
        pickupPhone: pickupPhone,
        pickupLat: pickupLat,
        pickupLng: pickupLng,
        dropName: dropName,
        dropLabel: dropLabel,
        dropArea: dropArea,
        dropPhone: dropPhone,
        dropAddress: dropAddress,
        dropLat: dropLat,
        dropLng: dropLng,
        dropNotes: dropNotes,
        dropInstructions: dropInstructions,
        items: items,
        etaMinutes: etaMinutes,
        readyAt: readyAt,
        deliveredAt: deliveredAt,
        riderStatusLabel: riderStatusLabel,
        placedAt: placedAt,
        assignedAt: assignedAt,
        pickedUpAt: pickedUpAt,
        cancelledAt: cancelledAt ?? DateTime.now(),
        proofUrl: proofUrl,
        awaitingPayment: awaitingPayment,
        arrivedAtDropoffAt: arrivedAtDropoffAt,
        doorstepWaitMinutes: doorstepWaitMinutes,
        waitEndsAt: waitEndsAt,
        deliveryFailedAt: deliveryFailedAt,
        deliveryFailureReason: deliveryFailureReason,
        returnedAt: returnedAt,
        endReason: reason,
        collectAt: collectAt,
        cashCollected: cashCollected,
        parcelContents: parcelContents,
        parcelWeightKg: parcelWeightKg,
        pickupNotes: pickupNotes,
      );

  factory RiderJob.fromJson(Map<String, dynamic> json, {bool offer = false}) {
    final pickup =
        Map<String, dynamic>.from(json['pickup'] as Map? ?? const {});
    final dropoff =
        Map<String, dynamic>.from(json['dropoff'] as Map? ?? const {});
    double? n(dynamic v) =>
        v is num ? v.toDouble() : (v is String ? double.tryParse(v) : null);
    int? i(dynamic v) =>
        v is num ? v.toInt() : (v is String ? int.tryParse(v) : null);
    String? s(dynamic v) {
      final text = v?.toString().trim();
      return text == null || text.isEmpty ? null : text;
    }

    DateTime? at(dynamic v) => DateTime.tryParse(v as String? ?? '')?.toLocal();
    final cod = json['is_cod'] as bool? ?? false;
    final parcel = json['kind'] == 'parcel';
    final details =
        Map<String, dynamic>.from(json['parcel'] as Map? ?? const {});
    final rawId = i(json['id']) ?? 0;
    return RiderJob(
      id: parcel ? -rawId.abs() : rawId,
      collectAt: s(json['collect_at']),
      cashCollected: json['cash_collected'] as bool? ?? false,
      parcelContents: s(details['contents']),
      parcelWeightKg: n(details['weight_kg']),
      pickupNotes: s(pickup['notes']),
      number: s(json['number']) ?? '#${json['id']}',
      status: s(json['status']) ?? '',
      statusLabel: s(json['status_label']),
      riderStatus: s(json['rider_status']),
      module: s(json['module']),
      currency: s(json['currency']),
      payout: n(json['payout']) ?? 0,
      distanceKm: n(json['distance_km']) ??
          n(json['approx_distance_km']) ??
          n(dropoff['approx_distance_km']) ??
          n(dropoff['distance_km']),
      isCod: cod,
      collectAmount:
          cod ? n(json['cod_amount']) ?? n(json['collect_amount']) : null,
      paymentLabel: s(json['payment_label']),
      itemCount: i(json['item_count']) ?? 0,
      // `view`: offer (pool), full (held), archived (finished, contact withheld).
      isOffer: offer || json['view'] == 'offer',
      pickupName: s(pickup['name']),
      pickupArea: s(pickup['area']) ?? s(pickup['city']),
      pickupAddress: s(pickup['address']),
      pickupPhone: s(pickup['phone']),
      pickupLat: n(pickup['lat']),
      pickupLng: n(pickup['lng']),
      dropName: s(dropoff['name']),
      dropLabel: s(dropoff['label']),
      dropArea: s(dropoff['area']) ?? s(dropoff['city']),
      dropPhone: s(dropoff['phone']),
      dropAddress: s(dropoff['address']),
      dropLat: n(dropoff['lat']),
      dropLng: n(dropoff['lng']),
      dropNotes: s(dropoff['notes']),
      dropInstructions: [
        for (final e in dropoff['instructions'] as List? ?? const [])
          if (e is Map && (e['label'] as String? ?? '').isNotEmpty)
            e['label'] as String,
      ],
      items: (json['items'] as List? ?? const [])
          .map(
              (e) => RiderJobItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(growable: false),
      etaMinutes: i(json['eta_minutes']),
      readyAt: at(json['ready_at']),
      deliveredAt: at(json['delivered_at']),
      riderStatusLabel: s(json['rider_status_label']),
      placedAt: at(json['placed_at']),
      assignedAt: at(json['assigned_at']),
      pickedUpAt: at(json['picked_up_at']),
      cancelledAt: at(json['cancelled_at']),
      proofUrl: s(json['proof_url']),
      awaitingPayment: json['awaiting_payment'] as bool? ?? false,
      arrivedAtDropoffAt: at(json['arrived_at_dropoff_at']),
      doorstepWaitMinutes: i(json['doorstep_wait_minutes']),
      waitEndsAt: at(json['wait_ends_at']),
      deliveryFailedAt: at(json['delivery_failed_at']),
      deliveryFailureReason: s(json['delivery_failure_reason']),
      returnedAt: at(json['returned_to_store_at']),
    );
  }
}

/// [RiderStage.atCustomer]: at the door ("I've arrived"), waiting for the
/// customer. [RiderStage.returning]: the delivery failed and the order is
/// going back to the store.
enum RiderStage {
  assigned,
  toStore,
  pickedUp,
  toCustomer,
  atCustomer,
  returning,
  delivered,
  cancelled,
}

/// Why a job ended on this device without being delivered.
enum RiderJobEnd { cancelled, unassigned }

/// Reasons a delivery can fail at the door (server keys).
abstract final class FailedDeliveryReasons {
  static const customerNoShow = 'customer_no_show';
  static const customerUnreachable = 'customer_unreachable';
  static const customerRefused = 'customer_refused';
  static const wrongAddress = 'wrong_address';
  static const unsafeLocation = 'unsafe_location';

  static const all = [
    customerNoShow,
    customerUnreachable,
    customerRefused,
    wrongAddress,
    unsafeLocation,
  ];

  /// These need the doorstep wait to have run out first.
  static const needWait = {customerNoShow, customerUnreachable};
}

class RiderJobItem {
  const RiderJobItem({required this.title, required this.qty, this.options});

  final String title;
  final int qty;
  final String? options;

  factory RiderJobItem.fromJson(Map<String, dynamic> json) => RiderJobItem(
        title: json['title'] as String? ?? '',
        qty: (json['qty'] as num?)?.toInt() ?? 1,
        options: json['options_summary'] as String?,
      );
}

/// One page of delivery history with Laravel's pagination meta.
class RiderJobPage {
  const RiderJobPage(
      {required this.jobs, required this.page, required this.lastPage});

  final List<RiderJob> jobs;
  final int page;
  final int lastPage;

  bool get hasMore => page < lastPage;
}
