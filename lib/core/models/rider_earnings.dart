class RiderEarnings {
  const RiderEarnings({
    this.periods = const {},
    this.total = 0,
    this.totalDeliveries = 0,
    this.cashHeld = 0,
    this.paidOut = 0,
    this.net = 0,
    this.pendingPayout = 0,
    this.cashCap,
    this.currency,
  });

  /// `today`, `week`, `month` → earned + deliveries.
  final Map<String, EarningsPeriod> periods;
  final double total;
  final int totalDeliveries;
  final double cashHeld;

  /// Everything the platform has already paid the rider.
  final double paidOut;

  /// Still owed: earned − cash held − paid out (negative means the rider owes
  /// the platform cash).
  final double net;

  /// Recorded by the platform but not yet sent.
  final double pendingPayout;

  /// Most cash the rider may hold; null when there's no cap.
  final double? cashCap;
  final String? currency;

  EarningsPeriod period(String key) => periods[key] ?? const EarningsPeriod();

  factory RiderEarnings.fromJson(Map<String, dynamic> json) {
    double n(dynamic v) =>
        v is num ? v.toDouble() : double.tryParse('${v ?? ''}') ?? 0;
    final raw = Map<String, dynamic>.from(json['periods'] as Map? ?? const {});
    final total = n(json['total']);
    final cashHeld = n(json['cash_held']);
    final paidOut = n(json['paid_out']);
    return RiderEarnings(
      periods: raw.map((key, value) => MapEntry(key,
          EarningsPeriod.fromJson(Map<String, dynamic>.from(value as Map)))),
      total: total,
      totalDeliveries: (json['total_deliveries'] as num?)?.toInt() ?? 0,
      cashHeld: cashHeld,
      paidOut: paidOut,
      net: json['net'] is num
          ? n(json['net'])
          : double.parse((total - cashHeld - paidOut).toStringAsFixed(2)),
      pendingPayout: n(json['pending_payout']),
      cashCap: json['cash_cap'] is num ? n(json['cash_cap']) : null,
      currency: json['currency'] as String?,
    );
  }
}

class EarningsPeriod {
  const EarningsPeriod({this.earned = 0, this.deliveries = 0});

  final double earned;
  final int deliveries;

  factory EarningsPeriod.fromJson(Map<String, dynamic> json) => EarningsPeriod(
        earned: (json['earned'] as num?)?.toDouble() ?? 0,
        deliveries: (json['deliveries'] as num?)?.toInt() ?? 0,
      );
}

/// A payment the platform made to the rider (`GET /api/rider/payouts`).
class RiderPayout {
  const RiderPayout({
    required this.id,
    required this.amount,
    this.currency,
    this.method,
    this.methodLabel,
    this.reference,
    this.notes,
    this.status,
    this.paidAt,
    this.periodFrom,
    this.periodTo,
  });

  final int id;
  final double amount;
  final String? currency;
  final String? method;
  final String? methodLabel;
  final String? reference;
  final String? notes;

  /// `paid` or `pending`.
  final String? status;
  final DateTime? paidAt;
  final DateTime? periodFrom;
  final DateTime? periodTo;

  bool get isPending => status == 'pending';

  factory RiderPayout.fromJson(Map<String, dynamic> json) {
    DateTime? at(dynamic v) => DateTime.tryParse(v as String? ?? '')?.toLocal();
    final amount = json['amount'];
    return RiderPayout(
      id: (json['id'] as num?)?.toInt() ?? 0,
      amount: amount is num
          ? amount.toDouble()
          : double.tryParse('${amount ?? ''}') ?? 0,
      currency: json['currency'] as String?,
      method: json['method'] as String?,
      methodLabel: json['method_label'] as String?,
      reference: json['reference'] as String?,
      notes: json['note'] as String? ?? json['notes'] as String?,
      status: json['status'] as String?,
      paidAt: at(json['paid_at'] ?? json['created_at']),
      periodFrom: at(json['period_from'] ?? json['period_start']),
      periodTo: at(json['period_to'] ?? json['period_end']),
    );
  }
}

/// One page of payouts.
class RiderPayoutPage {
  const RiderPayoutPage(
      {required this.payouts, required this.page, required this.lastPage});

  final List<RiderPayout> payouts;
  final int page;
  final int lastPage;

  bool get hasMore => page < lastPage;
}
