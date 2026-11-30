import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../config/app_bootstrap.dart';
import '../config/app_config_controller.dart';
import '../i18n/l10n.dart';

/// The one place an amount becomes a string, in the rider's market currency.
abstract final class Money {
  static MarketInfo get _market => Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().market
      : MarketInfo.fallback;

  static String get symbol => _market.currencySymbol;

  static String format(num amount, {bool signed = false, int? decimals}) {
    final market = _market;
    final value = amount.toDouble();
    final fixed = value.abs().toStringAsFixed(decimals ?? market.decimals);
    final dot = fixed.indexOf('.');
    final whole = dot == -1 ? fixed : fixed.substring(0, dot);
    final fraction = dot == -1 ? '' : fixed.substring(dot + 1);

    final grouped = StringBuffer();
    for (var i = 0; i < whole.length; i++) {
      if (i > 0 && (whole.length - i) % 3 == 0) {
        grouped.write(market.thousandsSeparator);
      }
      grouped.write(whole[i]);
    }
    final number = fraction.isEmpty
        ? grouped.toString()
        : '$grouped${market.decimalSeparator}$fraction';
    final withSymbol = market.symbolSuffix
        ? '$number ${market.currencySymbol}'
        : '${market.currencySymbol}$number';

    // Isolated left-to-right so the sign stays on the correct side in Arabic.
    if (value < 0) return '\u2066−$withSymbol\u2069';
    return signed ? '\u2066+$withSymbol\u2069' : withSymbol;
  }

  /// Short form for tiles: "1.2K" / "١٫٢ ألف" style, in the current locale,
  /// with the symbol on the market's side.
  static String compact(num amount) {
    final market = _market;
    if (amount.abs() < 1000) return format(amount, decimals: 0);
    final locale = Get.locale?.toLanguageTag() ?? 'en';
    final number = NumberFormat.compact(locale: locale).format(amount.abs());
    final withSymbol = market.symbolSuffix
        ? '$number ${market.currencySymbol}'
        : '${market.currencySymbol}$number';
    return amount < 0 ? '\u2066−$withSymbol\u2069' : withSymbol;
  }

  /// For amount text fields: the symbol goes in `prefixText` or `suffixText`
  /// depending on the market.
  static String? get inputPrefix =>
      _market.symbolSuffix ? null : _market.currencySymbol;
  static String? get inputSuffix =>
      _market.symbolSuffix ? _market.currencySymbol : null;

  /// An amount pre-filled into a text field: market decimals, no grouping.
  static String editText(num amount) {
    final decimals = _market.decimals;
    final whole = amount.truncateToDouble() == amount;
    return amount.toStringAsFixed(whole ? 0 : decimals);
  }

  /// Parses what a rider typed: accepts Arabic-Indic / Persian digits,
  /// the Arabic decimal separator and a comma decimal. Null when invalid.
  static double? parse(String input) {
    final normalized = normalizeDigits(input)
        .replaceAll(RegExp(r'[\s\u00A0]'), '')
        .replaceAll('٫', '.')
        .replaceAll('٬', '');
    if (normalized.isEmpty) return null;
    // "12,50" → 12.50; "1,250.50" → 1250.50
    final hasDot = normalized.contains('.');
    final cleaned = hasDot
        ? normalized.replaceAll(',', '')
        : normalized.replaceAll(',', '.');
    return double.tryParse(cleaned);
  }

  /// Whole numbers (stock, quantities) with the same digit handling.
  static int? parseInt(String input) =>
      int.tryParse(normalizeDigits(input).trim());

  static String normalizeDigits(String input) {
    const arabic = '٠١٢٣٤٥٦٧٨٩';
    const persian = '۰۱۲۳۴۵۶۷۸۹';
    final out = StringBuffer();
    for (final ch in input.split('')) {
      final a = arabic.indexOf(ch);
      final p = persian.indexOf(ch);
      out.write(a >= 0
          ? '$a'
          : p >= 0
              ? '$p'
              : ch);
    }
    return out.toString();
  }

  /// Distance in the market's unit, with a translated unit ("3.2 km" /
  /// "3.2 كم"). The number stays an LTR run inside Arabic text.
  static String distance(double km) {
    final strings = l10n;
    if (_market.distanceUnit == 'mi') {
      return strings.coreDistanceMi(_number(km * 0.621371));
    }
    return strings.coreDistanceKm(_number(km));
  }

  static String _number(double value) {
    final fixed = value.toStringAsFixed(1);
    final decimal = _market.decimalSeparator;
    return decimal == '.' ? fixed : fixed.replaceFirst('.', decimal);
  }
}
