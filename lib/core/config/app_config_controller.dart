import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../network/api_client.dart';
import '../session/session_store.dart';
import 'app_bootstrap.dart';

/// Owns the rider's market and the operator's branding. Hydrated from cache
/// before the first frame so every amount renders in the right currency,
/// then refreshed in the background (and after sign-in, when the market can
/// change to the rider's own).
class AppConfigController extends GetxService {
  AppConfigController({required SessionStore session, ApiClient? api})
      : _session = session,
        _api = api ?? ApiClient() {
    final cached = _session.bootstrapJson;
    if (cached != null) _apply(cached);
  }

  final SessionStore _session;
  final ApiClient _api;
  final _market = MarketInfo.fallback.obs;
  final _branding = const AppBranding().obs;
  final _languages = <BootstrapLanguage>[].obs;

  /// True once a bootstrap (cached or fresh) has been applied — before that
  /// [market] is the shared fallback. A phone field can wait on this.
  final loaded = false.obs;

  MarketInfo get market => _market.value;
  AppBranding get branding => _branding.value;

  /// Languages the operator enabled, from `/api/bootstrap`'s `languages`
  /// array. Empty until the first bootstrap (or when the backend hasn't set
  /// any up yet) — callers should treat that as "no restriction" and offer
  /// every bundled language rather than none.
  List<BootstrapLanguage> get enabledLanguages => _languages;

  /// Operator name for `{brand}` copy, safe before DI is ready.
  static String get siteTitle => Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().branding.siteTitle
      : AppBranding.defaultSiteTitle;

  /// The current market, safe before DI is ready.
  static MarketInfo get currentMarket => Get.isRegistered<AppConfigController>()
      ? Get.find<AppConfigController>().market
      : MarketInfo.fallback;

  /// Support contacts: the market's first, then the operator's.
  String? get supportPhone => market.supportPhone ?? branding.supportPhone;
  String? get supportEmail => market.supportEmail ?? branding.supportEmail;

  void _apply(Map<String, dynamic> data) {
    _market.value = MarketInfo.fromBootstrap(data);
    _branding.value = AppBranding.fromBootstrap(data);
    _languages.value = BootstrapLanguage.listFromBootstrap(data);
    loaded.value = true;
  }

  Future<void> refresh() async {
    try {
      final response =
          await _api.get('/api/bootstrap', auth: _session.accessToken != null);
      final data = Map<String, dynamic>.from(response['data'] as Map);
      _apply(data);
      await _session.saveBootstrap(data);
    } catch (error) {
      debugPrint('bootstrap refresh failed: $error');
    }
  }
}
