import 'package:flutter/widgets.dart';

/// One entry of `GET /api/bootstrap`'s `languages` array — the languages the
/// operator has enabled for this market. Absent/empty means the backend
/// hasn't opted in yet, so callers should fall back to every bundled
/// language rather than showing none.
class BootstrapLanguage {
  const BootstrapLanguage({
    required this.code,
    required this.name,
    required this.native,
    required this.isRtl,
    required this.isDefault,
  });

  final String code;
  final String name;
  final String native;
  final bool isRtl;
  final bool isDefault;

  factory BootstrapLanguage.fromJson(Map<String, dynamic> json) {
    return BootstrapLanguage(
      code: (json['code'] as String? ?? '').trim(),
      name: (json['name'] as String? ?? '').trim(),
      native: (json['native'] as String? ?? '').trim(),
      isRtl: json['dir'] == 'rtl',
      isDefault: json['is_default'] == true,
    );
  }

  /// Parses `data['languages']`, skipping entries without a code. Returns an
  /// empty list (not a throw) for a missing/malformed field.
  static List<BootstrapLanguage> listFromBootstrap(Map<String, dynamic> data) {
    final raw = data['languages'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => BootstrapLanguage.fromJson(Map<String, dynamic>.from(e)))
        .where((l) => l.code.isNotEmpty)
        .toList(growable: false);
  }
}

/// The market the rider works in, from `GET /api/bootstrap`: currency format,
/// phone rules and support contacts.
///
/// Until the first bootstrap arrives everything falls back to ONE market —
/// the backend's own default (`Market::default()`: US, `+1`, USD) — so the
/// currency, country flag and dialling code never disagree.
class MarketInfo {
  const MarketInfo({
    this.currencySymbol = fallbackCurrencySymbol,
    this.currencyCode = fallbackCurrencyCode,
    this.symbolSuffix = false,
    this.decimals = 2,
    this.thousandsSeparator = ',',
    this.decimalSeparator = '.',
    this.phonePrefix,
    this.phoneDigits,
    this.countryCode = fallbackCountryCode,
    this.distanceUnit = 'km',
    this.supportEmail,
    this.supportPhone,
  });

  static const fallbackCountryCode = 'US';
  static const fallbackDialCode = '+1';
  static const fallbackCurrencyCode = 'USD';
  static const fallbackCurrencySymbol = r'$';

  static const fallback = MarketInfo();

  final String currencySymbol;
  final String currencyCode;
  final bool symbolSuffix;
  final int decimals;
  final String thousandsSeparator;
  final String decimalSeparator;
  final String? phonePrefix;
  final int? phoneDigits;
  final String countryCode;
  final String distanceUnit;
  final String? supportEmail;
  final String? supportPhone;

  /// The market's dialling code with a leading `+` (`+92`); the shared
  /// fallback when the market has none. Use this for phone fields.
  String get dialCode {
    final prefix = phonePrefix?.trim();
    if (prefix == null || prefix.isEmpty) return fallbackDialCode;
    return prefix.startsWith('+') ? prefix : '+$prefix';
  }

  factory MarketInfo.fromBootstrap(Map<String, dynamic> data) {
    final market =
        Map<String, dynamic>.from(data['market'] as Map? ?? const {});
    final currency =
        Map<String, dynamic>.from(market['currency'] as Map? ?? const {});
    final phone =
        Map<String, dynamic>.from(market['phone'] as Map? ?? const {});
    final branding =
        Map<String, dynamic>.from(data['branding'] as Map? ?? const {});
    return MarketInfo(
      currencySymbol: currency['symbol'] as String? ?? fallbackCurrencySymbol,
      currencyCode: currency['code'] as String? ?? fallbackCurrencyCode,
      symbolSuffix: currency['position'] == 'suffix',
      decimals: (currency['decimals'] as num?)?.toInt() ?? 2,
      thousandsSeparator: currency['thousands_separator'] as String? ?? ',',
      decimalSeparator: currency['decimal_separator'] as String? ?? '.',
      phonePrefix: _nonEmpty(phone['prefix']),
      phoneDigits: (phone['digits'] as num?)?.toInt(),
      countryCode: _nonEmpty(market['country_code']) ?? fallbackCountryCode,
      distanceUnit: market['distance_unit'] as String? ?? 'km',
      supportEmail: _nonEmpty(branding['support_email']),
      supportPhone: _nonEmpty(branding['support_phone']),
    );
  }
}

/// The operator's branding from `GET /api/bootstrap` — the app never
/// hard-codes a brand name in copy; it passes [siteTitle] into `{brand}`.
class AppBranding {
  const AppBranding({
    this.siteTitle = defaultSiteTitle,
    this.primaryColor,
    this.supportEmail,
    this.supportPhone,
    this.logoUrl,
    this.logoDarkUrl,
    this.logoMarkUrl,
    this.faviconUrl,
  });

  /// Used only until the first bootstrap (then cached across launches).
  static const defaultSiteTitle = 'Taste Delivary';

  final String siteTitle;

  /// The operator's brand colour, when set. Not applied to [RiderColors]
  /// (the rider palette's tints are tuned to its own orange).
  final Color? primaryColor;
  final String? supportEmail;
  final String? supportPhone;

  /// Operator's uploaded logos (absolute URLs), null when none uploaded.
  /// [logoUrl] is for light backgrounds; [logoDarkUrl] is only set when a
  /// separate dark-background logo exists — use [logoFor] to pick one.
  final String? logoUrl;
  final String? logoDarkUrl;

  /// Square icon/mark.
  final String? logoMarkUrl;

  /// Web only; parsed for completeness.
  final String? faviconUrl;

  /// The logo to draw on a dark ([onDark]) or light background: the dark
  /// variant falls back to the regular logo when none was uploaded.
  String? logoFor({required bool onDark}) =>
      onDark ? (logoDarkUrl ?? logoUrl) : logoUrl;

  /// First letter of the brand, for monogram watermarks.
  String get initial =>
      siteTitle.trim().isEmpty ? '' : siteTitle.trim().characters.first;

  factory AppBranding.fromBootstrap(Map<String, dynamic> data) {
    final branding =
        Map<String, dynamic>.from(data['branding'] as Map? ?? const {});
    return AppBranding(
      siteTitle: _nonEmpty(branding['site_title']) ?? defaultSiteTitle,
      primaryColor: _parseHex(branding['primary_color']),
      supportEmail: _nonEmpty(branding['support_email']),
      supportPhone: _nonEmpty(branding['support_phone']),
      logoUrl: _stringOrNull(branding['logo_url']),
      logoDarkUrl: _stringOrNull(branding['logo_dark_url']),
      logoMarkUrl: _stringOrNull(branding['logo_mark_url']),
      faviconUrl: _stringOrNull(branding['favicon_url']),
    );
  }

  /// Only a non-empty string counts — anything else (null, numbers, maps
  /// from a malformed payload) means "not uploaded".
  static String? _stringOrNull(Object? value) {
    if (value is! String) return null;
    final text = value.trim();
    return text.isEmpty ? null : text;
  }

  static Color? _parseHex(Object? value) {
    var hex = value?.toString().trim().replaceFirst('#', '') ?? '';
    if (hex.length == 3) hex = hex.split('').map((c) => '$c$c').join();
    if (hex.length == 6) hex = 'FF$hex';
    if (hex.length != 8) return null;
    final parsed = int.tryParse(hex, radix: 16);
    return parsed == null ? null : Color(parsed);
  }
}

String? _nonEmpty(Object? value) {
  final text = value?.toString().trim();
  return text == null || text.isEmpty ? null : text;
}
