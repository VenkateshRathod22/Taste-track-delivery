import '../i18n/l10n.dart';

/// Cash the rider collected on the doorstep and hasn't handed in yet.
class CashLedger {
  const CashLedger({
    this.held = 0,
    this.cap = 0,
    this.collected = 0,
    this.settled = 0,
    this.currency,
    this.entries = const [],
    this.page = 1,
    this.lastPage = 1,
  });

  final double held;

  /// Most cash a rider should carry; 0 means the platform sets no limit.
  final double cap;

  /// All-time cash collected and handed in.
  final double collected;
  final double settled;
  final String? currency;
  final List<CashEntry> entries;
  final int page;
  final int lastPage;

  bool get hasMore => page < lastPage;
  bool get hasCap => cap > 0;

  /// Whether taking [amount] more in cash would go over the cap.
  bool wouldExceedCap(double amount) => hasCap && held + amount > cap;

  CashLedger appending(CashLedger next) => CashLedger(
        held: next.held,
        cap: next.cap,
        collected: next.collected,
        settled: next.settled,
        currency: next.currency,
        entries: [...entries, ...next.entries],
        page: next.page,
        lastPage: next.lastPage,
      );

  /// [meta] is Laravel's pagination block, wherever the server put it.
  factory CashLedger.fromJson(Map<String, dynamic> json,
      {Map<String, dynamic>? meta}) {
    double n(dynamic v) =>
        v is num ? v.toDouble() : double.tryParse('${v ?? ''}') ?? 0;
    final rawEntries = json['entries'];
    // Either a plain list or a paginator ({data: [...], meta: {...}}).
    final list = rawEntries is Map ? rawEntries['data'] : rawEntries;
    final pageMeta = Map<String, dynamic>.from((rawEntries is Map
            ? rawEntries['meta'] ?? rawEntries
            : json['entries_meta'] ?? json['meta'] ?? meta) as Map? ??
        const {});
    return CashLedger(
      held: n(json['held']),
      cap: n(json['cap']),
      collected: n(json['collected']),
      settled: n(json['settled']),
      currency: json['currency'] as String?,
      entries: (list as List? ?? const [])
          .map((e) => CashEntry.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(growable: false),
      page: (pageMeta['current_page'] as num?)?.toInt() ?? 1,
      lastPage: (pageMeta['last_page'] as num?)?.toInt() ?? 1,
    );
  }
}

class CashEntry {
  const CashEntry({
    required this.kind,
    required this.amount,
    this.orderNumber,
    this.method,
    this.reference,
    this.detail,
    this.at,
  });

  /// `collected` (a cash-on-delivery order) or `settled` (cash handed in).
  final String kind;
  final String? orderNumber;

  /// How a settlement was made: `hub_deposit`, `bank_transfer`,
  /// `payout_deduction`.
  final String? method;
  final String? reference;
  final String? detail;
  final double amount;
  final DateTime? at;

  bool get collected => kind == 'collected';

  /// Built here rather than taken from the server so it's in the rider's
  /// language. Order numbers are isolated left-to-right for Arabic.
  String get title {
    final t = l10n;
    if (collected) {
      final number = orderNumber;
      return number == null
          ? t.cashEntryCollectedPlain
          : t.cashEntryCollected(ltr(number));
    }
    return switch (method) {
      'hub_deposit' => t.cashEntryHubDeposit,
      'bank_transfer' => t.cashEntryBankTransfer,
      'payout_deduction' => t.cashEntryPayoutDeduction,
      _ => t.cashEntrySettled,
    };
  }

  factory CashEntry.fromJson(Map<String, dynamic> json) {
    final kind = json['kind'] as String? ?? 'collected';
    final reference = json['reference'] as String?;
    return CashEntry(
      kind: kind,
      orderNumber: json['order_number'] as String?,
      method: json['method'] as String?,
      reference: reference,
      // Customer name for collections, the receipt reference for hand-ins.
      detail: json['detail'] as String? ?? reference,
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      at: DateTime.tryParse(json['at'] as String? ?? '')?.toLocal(),
    );
  }
}
