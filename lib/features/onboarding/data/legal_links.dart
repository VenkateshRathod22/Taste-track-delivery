import 'package:url_launcher/url_launcher.dart';

import '../../../core/config/api_config.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/state/rider_state.dart';

/// The operator's public legal pages (terms, privacy), served by the same
/// backend as the API at `/{slug}` — see `routes/web.php` there.
abstract final class LegalLinks {
  static const terms = 'terms';
  static const privacy = 'privacy';

  /// The public site shares the API's origin; any path prefix on the API base
  /// is not part of the web routes, so only the origin is kept.
  static Uri page(String slug) {
    final base = Uri.parse(ApiConfig.baseUrl);
    return Uri(
      scheme: base.scheme,
      host: base.host,
      port: base.hasPort ? base.port : null,
      path: '/$slug',
    );
  }

  static Future<void> open(String slug) async {
    final uri = page(slug);
    var opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
    } catch (_) {}
    if (!opened) RiderState.toast(l10n.onbCannotOpen(uri.toString()));
  }
}
