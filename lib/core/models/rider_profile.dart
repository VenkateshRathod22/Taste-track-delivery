/// One uploaded rider document and where its review stands.
class RiderDocumentInfo {
  const RiderDocumentInfo({
    required this.type,
    this.status = 'pending',
    this.rejectionReason,
    this.fileUrl,
  });

  final String type;

  /// `pending`, `approved` or `rejected`.
  final String status;
  final String? rejectionReason;
  final String? fileUrl;

  bool get isApproved => status == 'approved';
  bool get isRejected => status == 'rejected';
  bool get isPending => !isApproved && !isRejected;

  factory RiderDocumentInfo.fromJson(Map<String, dynamic> json) =>
      RiderDocumentInfo(
        type: json['type'].toString(),
        status: json['status'] as String? ?? 'pending',
        rejectionReason: _blankToNull(json['rejection_reason']),
        fileUrl: json['file_url'] as String?,
      );
}

/// A delivery zone a rider can work in.
class RiderZone {
  const RiderZone({required this.id, required this.name, this.city});

  final int id;
  final String name;
  final String? city;

  factory RiderZone.fromJson(Map<String, dynamic> json) => RiderZone(
        id: (json['id'] as num).toInt(),
        name: json['name']?.toString() ?? '',
        city: _blankToNull(json['city']),
      );
}

/// An approved rider's open request to work another zone; an admin decides.
class RiderZoneChange {
  const RiderZoneChange(
      {required this.zoneId,
      required this.zoneName,
      this.crossesMarkets = false,
      this.requestedAt});

  final int zoneId;
  final String zoneName;
  final bool crossesMarkets;
  final DateTime? requestedAt;

  static RiderZoneChange? fromJson(Object? json) {
    if (json is! Map) return null;
    final zone = json['zone'];
    if (zone is! Map || zone['id'] is! num) return null;
    return RiderZoneChange(
      zoneId: (zone['id'] as num).toInt(),
      zoneName: zone['name']?.toString() ?? '',
      crossesMarkets: json['crosses_markets'] as bool? ?? false,
      requestedAt:
          DateTime.tryParse(json['requested_at']?.toString() ?? '')?.toLocal(),
    );
  }
}

/// Why the server has the rider offline when they didn't switch off
/// themselves (`offline_reason`).
enum RiderOfflineReason {
  /// The rider switched off.
  self,

  /// No check-in from the app for a while (closed by the OS, no signal).
  inactive,

  /// Support took them offline.
  forced,

  /// The account was suspended.
  suspended;

  static RiderOfflineReason? parse(Object? value) =>
      switch (value?.toString()) {
        'self' => RiderOfflineReason.self,
        'inactive' || 'auto_offline' => RiderOfflineReason.inactive,
        'forced' || 'forced_offline' => RiderOfflineReason.forced,
        'suspended' => RiderOfflineReason.suspended,
        _ => null,
      };
}

String? _blankToNull(Object? value) {
  final text = value?.toString().trim();
  return text == null || text.isEmpty ? null : text;
}

/// The rider's account as `GET /api/rider/profile` returns it.
class RiderProfile {
  const RiderProfile({
    required this.status,
    required this.statusLabel,
    required this.isOnline,
    required this.name,
    this.rejectionReason,
    this.phone,
    this.email,
    this.avatar,
    this.city,
    this.dateOfBirth,
    this.zoneId,
    this.zoneName,
    this.vehicleType = 'bike',
    this.vehicleLabel = '',
    this.vehicleMotorised = true,
    this.vehiclePlate,
    this.vehicleModel,
    this.vehicleColor,
    this.licenseNumber,
    this.payoutMethod,
    this.payoutHolder,
    this.payoutProvider,
    this.payoutMasked,
    this.payoutVerified,
    this.documents = const {},
    this.documentInfo = const {},
    this.requiredDocuments = const [],
    this.missing = const {},
    this.canSubmit = false,
    this.deliveries = 0,
    this.rating,
    this.memberSince,
    this.isDispatchable = false,
    this.lastOnlineAt,
    this.offlineReason,
    this.offlineAt,
    this.heartbeatSeconds = 60,
    this.onlineTtlMinutes = 15,
    this.marketCurrency,
    this.marketTimezone,
    this.utcOffsetMinutes,
    this.cashCapReached = false,
    this.maxActiveJobs = 0,
    this.activeJobs = 0,
    this.doorstepWaitMinutes = 5,
    this.pendingZoneChange,
  });

  final String status;
  final String statusLabel;
  final String? rejectionReason;
  final bool isOnline;
  final String name;
  final String? phone;
  final String? email;
  final String? avatar;
  final String? city;
  final DateTime? dateOfBirth;
  final int? zoneId;
  final String? zoneName;
  final String vehicleType;
  final String vehicleLabel;
  final bool vehicleMotorised;
  final String? vehiclePlate;
  final String? vehicleModel;
  final String? vehicleColor;
  final String? licenseNumber;
  final String? payoutMethod;
  final String? payoutHolder;
  final String? payoutProvider;
  final String? payoutMasked;

  /// False while changed payout details wait for the team to re-check them;
  /// null when the server doesn't say.
  final bool? payoutVerified;

  /// Uploaded documents by type → status (`pending`, `approved`, `rejected`).
  final Map<String, String> documents;

  /// Uploaded documents by type, with review notes.
  final Map<String, RiderDocumentInfo> documentInfo;

  /// Document types this rider must upload, in display order.
  final List<String> requiredDocuments;

  /// Onboarding step → missing fields. Empty when complete.
  final Map<String, List<String>> missing;
  final bool canSubmit;
  final int deliveries;
  final double? rating;
  final String? memberSince;

  /// Online and seen recently enough to be offered jobs.
  final bool isDispatchable;
  final DateTime? lastOnlineAt;
  final RiderOfflineReason? offlineReason;
  final DateTime? offlineAt;

  /// How often the app checks in while online.
  final int heartbeatSeconds;

  /// No check-in for this long and the server takes the rider offline.
  final int onlineTtlMinutes;
  final String? marketCurrency;
  final String? marketTimezone;

  /// The market's current UTC offset — "today" for the rider is the
  /// market's day, the same as the server's earnings periods.
  final int? utcOffsetMinutes;
  final bool cashCapReached;

  /// Most jobs the rider may hold at once; 0 = no limit.
  final int maxActiveJobs;
  final int activeJobs;
  final int doorstepWaitMinutes;
  final RiderZoneChange? pendingZoneChange;

  /// Taken offline by the system or support rather than by the rider.
  bool get offlineNotByChoice =>
      !isOnline &&
      (offlineReason == RiderOfflineReason.inactive ||
          offlineReason == RiderOfflineReason.forced);

  bool get isApproved => status == 'approved';
  bool get isUnderReview => status == 'pending_review';
  bool get isRejected => status == 'rejected';
  bool get isEditable => status == 'draft' || status == 'rejected';
  bool get isSuspended => status == 'suspended';

  bool get hasPayout => payoutMasked != null && payoutMasked!.isNotEmpty;

  /// Payout details were changed and are waiting to be re-verified.
  bool get payoutPendingVerification => payoutVerified == false && hasPayout;

  RiderDocumentInfo? document(String type) => documentInfo[type];

  List<RiderDocumentInfo> get rejectedDocuments =>
      documentInfo.values.where((d) => d.isRejected).toList(growable: false);

  factory RiderProfile.fromJson(Map<String, dynamic> json) {
    final vehicle =
        Map<String, dynamic>.from(json['vehicle'] as Map? ?? const {});
    final payout =
        Map<String, dynamic>.from(json['payout'] as Map? ?? const {});
    final stats = Map<String, dynamic>.from(json['stats'] as Map? ?? const {});
    final zone = json['zone'] is Map
        ? Map<String, dynamic>.from(json['zone'] as Map)
        : null;
    final docs = <String, String>{};
    final docInfo = <String, RiderDocumentInfo>{};
    for (final doc in (json['documents'] as List? ?? const [])) {
      final info =
          RiderDocumentInfo.fromJson(Map<String, dynamic>.from(doc as Map));
      docs[info.type] = info.status;
      docInfo[info.type] = info;
    }
    final missing = <String, List<String>>{};
    final rawMissing = json['missing'];
    if (rawMissing is Map) {
      rawMissing.forEach((key, value) {
        missing[key.toString()] = value is List
            ? value.map((e) => e.toString()).toList()
            : const <String>[];
      });
    }
    final rawVerified = payout['verified'] ?? json['payout_verified'];
    final market =
        Map<String, dynamic>.from(json['market'] as Map? ?? const {});
    final dispatch =
        Map<String, dynamic>.from(json['dispatch'] as Map? ?? const {});
    DateTime? at(Object? v) =>
        DateTime.tryParse(v?.toString() ?? '')?.toLocal();
    int? n(Object? v) =>
        v is num ? v.toInt() : int.tryParse(v?.toString() ?? '');
    return RiderProfile(
      status: json['status'] as String? ?? 'draft',
      statusLabel: json['status_label'] as String? ?? '',
      rejectionReason: _blankToNull(json['rejection_reason']),
      isOnline: json['is_online'] as bool? ?? false,
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      avatar: json['avatar'] as String?,
      city: json['city'] as String?,
      dateOfBirth: DateTime.tryParse(json['date_of_birth']?.toString() ?? ''),
      zoneId:
          (zone?['id'] as num?)?.toInt() ?? (json['zone_id'] as num?)?.toInt(),
      zoneName: zone?['name'] as String?,
      vehicleType: vehicle['type'] as String? ?? 'bike',
      vehicleLabel: vehicle['label'] as String? ?? '',
      vehicleMotorised: vehicle['motorised'] as bool? ?? true,
      vehiclePlate: vehicle['plate'] as String?,
      vehicleModel: vehicle['model'] as String?,
      vehicleColor: vehicle['color'] as String?,
      licenseNumber: vehicle['license_number'] as String?,
      payoutMethod: payout['method'] as String?,
      payoutHolder: payout['account_holder'] as String?,
      payoutProvider: payout['provider'] as String?,
      payoutMasked: payout['account_masked'] as String?,
      payoutVerified: rawVerified is bool ? rawVerified : null,
      documents: docs,
      documentInfo: docInfo,
      requiredDocuments: (json['required_documents'] as List? ?? const [])
          .map((e) => e is Map ? e['type'].toString() : e.toString())
          .toList(growable: false),
      missing: missing,
      canSubmit: json['can_submit'] as bool? ?? false,
      deliveries: (stats['deliveries'] as num?)?.toInt() ?? 0,
      rating: (stats['rating'] as num?)?.toDouble(),
      memberSince: stats['member_since']?.toString(),
      isDispatchable: json['is_dispatchable'] as bool? ?? false,
      lastOnlineAt: at(json['last_online_at']),
      offlineReason: RiderOfflineReason.parse(json['offline_reason']),
      offlineAt: at(json['offline_at']),
      heartbeatSeconds: n(json['heartbeat_seconds']) ?? 60,
      onlineTtlMinutes: n(json['online_ttl_minutes']) ?? 15,
      marketCurrency: _blankToNull(market['currency']),
      marketTimezone: _blankToNull(market['timezone']),
      utcOffsetMinutes: n(market['utc_offset_minutes']),
      cashCapReached:
          (json['cash_cap_reached'] ?? stats['cash_cap_reached']) as bool? ??
              false,
      maxActiveJobs: n(dispatch['max_active_jobs']) ?? 0,
      activeJobs: n(dispatch['active_jobs']) ?? 0,
      doorstepWaitMinutes: n(dispatch['doorstep_wait_minutes']) ?? 5,
      pendingZoneChange: RiderZoneChange.fromJson(json['pending_zone_change']),
    );
  }
}
