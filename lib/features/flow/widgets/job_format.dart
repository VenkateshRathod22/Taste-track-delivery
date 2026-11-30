import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart' as i18n;
import '../../../core/money/money.dart';

/// Formatting shared by the job, earnings and history screens: amounts in a
/// job's own currency, localized distances and dates, and left-to-right
/// isolation for numbers that mustn't reorder inside Arabic text.
abstract final class JobFormat {
  static String get _locale => Get.locale?.toLanguageTag() ?? 'en';

  static String? get _marketCurrency => Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().market.currencyCode
      : null;

  /// Wraps [text] in a left-to-right isolate (order numbers, phones, plates).
  static String ltr(String text) => i18n.ltr(text);

  /// An amount in [currency] (ISO code). Uses the market's own formatting
  /// when it's the market currency, or when the server sent none.
  static String money(num amount,
      {String? currency, bool signed = false, int? decimals}) {
    final code = currency?.toUpperCase();
    if (code == null || code.isEmpty || code == _marketCurrency) {
      return Money.format(amount, signed: signed, decimals: decimals);
    }
    final simple = NumberFormat.simpleCurrency(locale: 'en', name: code);
    final format = NumberFormat.currency(
      locale: 'en',
      name: code,
      symbol: simple.currencySymbol,
      decimalDigits: decimals ?? simple.decimalDigits,
    );
    final text = format.format(amount.abs());
    if (amount < 0) return ltr('−$text');
    return ltr(signed ? '+$text' : text);
  }

  /// Distance in the market's unit with the locale's digits and unit word.
  static String distance(double km) {
    final miles = Get.isRegistered<AppConfigController>() &&
        Get.find<AppConfigController>().market.distanceUnit == 'mi';
    final value =
        NumberFormat('0.0', _locale).format(miles ? km * 0.621371 : km);
    return miles ? i18n.l10n.distanceMi(value) : i18n.l10n.distanceKm(value);
  }

  static String number(num value) =>
      NumberFormat.decimalPattern(_locale).format(value);

  /// "3×" kept in that order in Arabic.
  static String qty(int qty) => ltr('$qty×');

  static String orderNumber(String number) => ltr(number);

  static String date(DateTime at) => DateFormat.yMMMd(_locale).format(at);

  static String dateTime(DateTime at) =>
      DateFormat.yMMMd(_locale).add_jm().format(at);

  static String time(DateTime at) => DateFormat.jm(_locale).format(at);
}
