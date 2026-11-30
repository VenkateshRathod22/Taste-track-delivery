import 'dart:convert';

import '../i18n/l10n.dart';

class ApiException implements Exception {
  const ApiException(this.message,
      {this.statusCode,
      this.fieldErrors,
      this.code,
      this.serverMessage,
      this.retryAfter,
      this.data = const {}});

  /// Always displayable: the server's (Accept-Language localised) sentence,
  /// or the app's own localised generic error when the server sent none.
  final String message;
  final int? statusCode;
  final Map<String, List<String>>? fieldErrors;

  /// Stable machine value (`wrong_role`, `account_banned`,
  /// `rider_not_approved`, …). Match on this, never on [message].
  final String? code;

  /// The server's own sentence, null when it sent none (or a 5xx whose text
  /// isn't meant for riders). Lets a caller pick its own wording instead.
  final String? serverMessage;

  /// From a 429's `Retry-After`: how long before trying again makes sense.
  final Duration? retryAfter;

  /// The rest of the JSON error body (e.g. `max_active_jobs`, `retry_after`,
  /// `offline_reason`), for callers that need more than the code.
  final Map<String, dynamic> data;

  bool get isUnauthenticated => statusCode == 401;
  bool get isForbidden => statusCode == 403;

  /// The server throttled the request. [message] is its localised
  /// explanation — show it; never a reason to sign out.
  bool get isRateLimited => statusCode == 429;

  factory ApiException.fromResponse(int statusCode, String body,
      {Duration? retryAfter}) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        final errors = decoded['errors'];
        Map<String, List<String>>? fieldErrors;
        if (errors is Map) {
          fieldErrors = errors.map(
            (key, value) => MapEntry(
              key.toString(),
              value is List
                  ? value.map((e) => e.toString()).toList()
                  : [value.toString()],
            ),
          );
        }
        // 5xx text ("Server Error") is for logs, not riders.
        final server = statusCode >= 500
            ? null
            : fieldErrors?.values.firstOrNull?.firstOrNull ??
                _nonEmpty(decoded['message']);
        return ApiException(server ?? _fallback(statusCode),
            statusCode: statusCode,
            fieldErrors: fieldErrors,
            code: _nonEmpty(decoded['code']),
            serverMessage: server,
            retryAfter: retryAfter,
            data: decoded);
      }
    } catch (_) {
      // Fall through to the generic message.
    }
    return ApiException(_fallback(statusCode),
        statusCode: statusCode, retryAfter: retryAfter);
  }

  static String _fallback(int statusCode) =>
      statusCode == 429 ? l10n.authErrorTooMany : l10n.errorGeneric;

  static String? _nonEmpty(Object? value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? null : text;
  }

  @override
  String toString() => message;
}
