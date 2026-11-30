// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';

// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// import '../config/api_config.dart';
// import '../session/session_store.dart';
// import 'api_exception.dart';
// import 'connection_status.dart';
// import 'http_client.dart';
// import 'rate_limit_gate.dart';
// import 'token_renewal.dart';

// /// Thin JSON client. Reads the bearer token from [SessionStore] on every call
// /// so a sign-in or sign-out is picked up without re-creating repositories.
// class ApiClient {
//   ApiClient({http.Client? client}) : _client = client ?? newHttpClient();

//   final http.Client _client;

//   static const _timeout = Duration(seconds: 20);

//   /// Called when an authenticated request comes back 401 — the token was
//   /// revoked or expired. [SessionService] resets the app and signs out.
//   static void Function()? onUnauthorized;

//   /// Called when an authenticated request comes back 403 with a stable
//   /// `code` (`rider_not_approved`, `rider_suspended`, `account_banned`, …).
//   static void Function(String code)? onForbidden;

//   /// Renews an expired token after a 401 and retries the request once (see
//   /// [TokenRenewal]); only a failed renewal reaches [onUnauthorized].
//   /// Installed by `SessionService.attach`.
//   static TokenRenewal? tokenRenewal;

//   /// Calls that never renew: sign-in (the renewal call itself), sign-out,
//   /// and the push-token calls made around them.
//   static const _noRenewalPaths = {
//     '/api/auth/firebase',
//     '/api/auth/logout',
//     _pushTokenPath,
//   };

//   /// Renewal re-registers the push token itself; renewing on this call too
//   /// could chain renewals if the server kept rejecting fresh tokens.
//   static const _pushTokenPath = '/api/devices/fcm-token';

//   /// Shared across clients: a 429 blocks that route app-wide until its
//   /// `Retry-After` has passed. Nothing is retried automatically.
//   static final RateLimitGate rateLimits = RateLimitGate();

//   String? get _token => Get.isRegistered<SessionStore>()
//       ? Get.find<SessionStore>().accessToken
//       : null;

//   /// The app's language, so server messages come back localised.
//   static String get _language =>
//       Get.locale?.languageCode ??
//       (Get.isRegistered<SessionStore>()
//           ? Get.find<SessionStore>().languageCode
//           : null) ??
//       'en';

//   Uri _uri(String path, [Map<String, String>? query]) {
//     final base = Uri.parse('${ApiConfig.baseUrl}$path');
//     if (query == null || query.isEmpty) return base;
//     return base.replace(queryParameters: query);
//   }

//   Map<String, String> _headers({bool auth = true, bool json = true}) => {
//         'Accept': 'application/json',
//         'Accept-Language': _language,
//         if (json) 'Content-Type': 'application/json',
//         if (auth && _token != null) 'Authorization': 'Bearer $_token',
//       };

//   Future<Map<String, dynamic>> get(String path,
//       {Map<String, String>? query, bool auth = true}) {
//     return _send(
//         'GET',
//         path,
//         auth,
//         () => _client
//             .get(_uri(path, query), headers: _headers(auth: auth))
//             .timeout(_timeout));
//   }

//   Future<Map<String, dynamic>> post(String path,
//       {Map<String, dynamic>? body, bool auth = true}) {
//     return _send(
//         'POST',
//         path,
//         auth,
//         () => _client
//             .post(_uri(path),
//                 headers: _headers(auth: auth), body: jsonEncode(body ?? {}))
//             .timeout(_timeout));
//   }

//   Future<Map<String, dynamic>> patch(String path,
//       {Map<String, dynamic>? body, bool auth = true}) {
//     return _send(
//         'PATCH',
//         path,
//         auth,
//         () => _client
//             .patch(_uri(path),
//                 headers: _headers(auth: auth), body: jsonEncode(body ?? {}))
//             .timeout(_timeout));
//   }

//   Future<Map<String, dynamic>> delete(String path,
//       {bool auth = true, Duration? timeout, Map<String, dynamic>? body}) {
//     return _send(
//         'DELETE',
//         path,
//         auth,
//         () => _client
//             .delete(_uri(path),
//                 headers: _headers(auth: auth),
//                 body: body == null || body.isEmpty ? null : jsonEncode(body))
//             .timeout(timeout ?? _timeout));
//   }

//   /// Multipart upload to `/api/uploads`; returns the stored file's public URL.
//   Future<String> upload(File file, {required String folder}) async {
//     // Built per attempt: a multipart request can only be sent once, and a
//     // retry after token renewal needs the new Authorization header.
//     final decoded = await _send('POST', '/api/uploads', true, () async {
//       final request = http.MultipartRequest('POST', _uri('/api/uploads'))
//         ..headers.addAll(_headers(json: false))
//         ..fields['folder'] = folder
//         ..files.add(await http.MultipartFile.fromPath('file', file.path));
//       return http.Response.fromStream(
//           await _client.send(request).timeout(const Duration(seconds: 60)));
//     });
//     final data = decoded['data'] as Map<String, dynamic>;
//     return data['url'] as String;
//   }

//   /// One request through the shared pipeline: the local rate-limit gate,
//   /// silent token renewal + a single retry on 401, 429 bookkeeping, decode.
//   /// [send] must build a fresh request each call (headers read the token
//   /// from [SessionStore], which renewal updates).
//   Future<Map<String, dynamic>> _send(String method, String path, bool auth,
//       Future<http.Response> Function() send) async {
//     final gateKey = RateLimitGate.keyFor(method, path);
//     final blocked = rateLimits.blocked(gateKey);
//     if (blocked != null) {
//       throw ApiException.fromResponse(429, blocked.body,
//           retryAfter: blocked.wait);
//     }

//     final sentToken = auth ? _token : null;
//     var response = await _tracked(send);

//     if (response.statusCode == 401 && sentToken != null) {
//       final fresh = await renewAfterUnauthorized(sentToken,
//           path: path, response: response);
//       // Exactly one retry. If it 401s again, _decode signs out.
//       if (fresh != null) response = await _tracked(send);
//     }

//     if (response.statusCode == 429) {
//       rateLimits.record(
//         gateKey,
//         RateLimitGate.parseRetryAfter(response.headers['retry-after']),
//         response.body,
//       );
//     }

//     // The push-token call runs at app start, before any other request, and
//     // is never renewed: its 401 must not end the shift. The next real request
//     // renews the token, and renewal re-registers the device.
//     return _decode(response,
//         authed: sentToken != null && path != _pushTokenPath);
//   }

//   /// After a 401 for a request sent with [sentToken]: a token to retry with
//   /// (already stored in [SessionStore]), or null to fall through to the
//   /// usual 401 handling ([onUnauthorized]). When renewal is deferred
//   /// (offline, throttled, server error, or the 401 belongs to a session
//   /// that has since been replaced) the session is kept and the reason is
//   /// thrown instead. Public for requests made outside this client
//   /// (`uploadWithProgress`).
//   static Future<String?> renewAfterUnauthorized(
//     String sentToken, {
//     required String path,
//     required http.Response response,
//   }) async {
//     final renewal = tokenRenewal;
//     if (renewal == null || _noRenewalPaths.contains(path)) return null;
//     try {
//       return await renewal.renewFor(sentToken);
//     } on TokenRenewalDeferred catch (deferred) {
//       final cause = deferred.cause;
//       if (cause is ApiException ||
//           cause is SocketException ||
//           cause is TimeoutException ||
//           cause is http.ClientException) {
//         throw cause;
//       }
//       throw ApiException.fromResponse(response.statusCode, response.body);
//     }
//   }

//   Map<String, dynamic> _decode(http.Response response, {required bool authed}) {
//     if (response.statusCode >= 200 && response.statusCode < 300) {
//       if (response.body.isEmpty) return {};
//       final decoded = jsonDecode(response.body);
//       return decoded is Map<String, dynamic> ? decoded : {'data': decoded};
//     }
//     final error = ApiException.fromResponse(
//       response.statusCode,
//       response.body,
//       retryAfter: response.statusCode == 429
//           ? RateLimitGate.parseRetryAfter(response.headers['retry-after'])
//           : null,
//     );
//     if (authed) {
//       if (error.isUnauthenticated) {
//         onUnauthorized?.call();
//       } else if (error.isForbidden && error.code != null) {
//         onForbidden?.call(error.code!);
//       }
//     }
//     throw error;
//   }

//   /// [send], noting in [ConnectionStatus] whether the request reached the
//   /// server (an answer of any status) or never got one (no connection, DNS,
//   /// TLS, timeout).
//   static Future<http.Response> _tracked(
//       Future<http.Response> Function() send) async {
//     try {
//       final response = await send();
//       ConnectionStatus.offline.value = false;
//       return response;
//     } on Object catch (error) {
//       if (error is SocketException ||
//           error is TimeoutException ||
//           error is HandshakeException ||
//           error is http.ClientException) {
//         ConnectionStatus.offline.value = true;
//       }
//       rethrow;
//     }
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../session/session_store.dart';
import 'api_exception.dart';
import 'api_logger.dart';
import 'connection_status.dart';
import 'http_client.dart';
import 'rate_limit_gate.dart';
import 'token_renewal.dart';

/// Thin JSON client. Reads the bearer token from [SessionStore] on every call
/// so a sign-in or sign-out is picked up without re-creating repositories.
///
/// All requests are logged centrally through [ApiLogger]. To include the
/// originating GetX controller and method, wrap the controller action with
/// [ApiLogContext.run].
class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? newHttpClient();

  final http.Client _client;

  static const _timeout = Duration(seconds: 20);
  static const _uploadTimeout = Duration(seconds: 60);

  /// Called when an authenticated request comes back 401 — the token was
  /// revoked or expired. [SessionService] resets the app and signs out.
  static void Function()? onUnauthorized;

  /// Called when an authenticated request comes back 403 with a stable
  /// `code` (`rider_not_approved`, `rider_suspended`, `account_banned`, …).
  static void Function(String code)? onForbidden;

  /// Renews an expired token after a 401 and retries the request once (see
  /// [TokenRenewal]); only a failed renewal reaches [onUnauthorized].
  /// Installed by `SessionService.attach`.
  static TokenRenewal? tokenRenewal;

  /// Calls that never renew: sign-in (the renewal call itself), sign-out,
  /// and the push-token calls made around them.
  static const _noRenewalPaths = {
    '/api/auth/firebase',
    '/api/auth/logout',
    _pushTokenPath,
  };

  /// Renewal re-registers the push token itself; renewing on this call too
  /// could chain renewals if the server kept rejecting fresh tokens.
  static const _pushTokenPath = '/api/devices/fcm-token';

  /// Shared across clients: a 429 blocks that route app-wide until its
  /// `Retry-After` has passed. Nothing is retried automatically.
  static final RateLimitGate rateLimits = RateLimitGate();

  String? get _token => Get.isRegistered<SessionStore>()
      ? Get.find<SessionStore>().accessToken
      : null;

  /// The app's language, so server messages come back localised.
  static String get _language =>
      Get.locale?.languageCode ??
      (Get.isRegistered<SessionStore>()
          ? Get.find<SessionStore>().languageCode
          : null) ??
      'en';

  Uri _uri(String path, [Map<String, String>? query]) {
    final base = Uri.parse('${ApiConfig.baseUrl}$path');
    if (query == null || query.isEmpty) return base;
    return base.replace(queryParameters: query);
  }

  Map<String, String> _headers({bool auth = true, bool json = true}) => {
        'Accept': 'application/json',
        'Accept-Language': _language,
        if (json) 'Content-Type': 'application/json',
        if (auth && _token != null) 'Authorization': 'Bearer $_token',
      };

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? query,
    bool auth = true,
  }) {
    final uri = _uri(path, query);
    return _send(
      'GET',
      path,
      auth,
      uri: uri,
      send: (headers) => _client.get(uri, headers: headers).timeout(_timeout),
    );
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) {
    final uri = _uri(path);
    final requestBody = body ?? <String, dynamic>{};
    return _send(
      'POST',
      path,
      auth,
      uri: uri,
      requestBody: requestBody,
      send: (headers) => _client
          .post(uri, headers: headers, body: jsonEncode(requestBody))
          .timeout(_timeout),
    );
  }

  Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) {
    final uri = _uri(path);
    final requestBody = body ?? <String, dynamic>{};
    return _send(
      'PATCH',
      path,
      auth,
      uri: uri,
      requestBody: requestBody,
      send: (headers) => _client
          .patch(uri, headers: headers, body: jsonEncode(requestBody))
          .timeout(_timeout),
    );
  }

  Future<Map<String, dynamic>> delete(
    String path, {
    bool auth = true,
    Duration? timeout,
    Map<String, dynamic>? body,
  }) {
    final uri = _uri(path);
    return _send(
      'DELETE',
      path,
      auth,
      uri: uri,
      requestBody: body,
      send: (headers) => _client
          .delete(
            uri,
            headers: headers,
            body: body == null || body.isEmpty ? null : jsonEncode(body),
          )
          .timeout(timeout ?? _timeout),
    );
  }

  /// Multipart upload to `/api/uploads`; returns the stored file's public URL.
  Future<String> upload(File file, {required String folder}) async {
    final uri = _uri('/api/uploads');
    final decoded = await _send(
      'POST',
      '/api/uploads',
      true,
      uri: uri,
      json: false,
      requestBody: {
        'folder': folder,
        'file': '[multipart file; contents omitted]',
      },
      send: (headers) async {
        // Build a new multipart request for every attempt because a request
        // body can only be sent once; retries must use the latest auth token.
        final request = http.MultipartRequest('POST', uri)
          ..headers.addAll(headers)
          ..fields['folder'] = folder
          ..files.add(await http.MultipartFile.fromPath('file', file.path));

        final streamed = await _client.send(request).timeout(_uploadTimeout);
        return http.Response.fromStream(streamed).timeout(_uploadTimeout);
      },
    );

    final data = decoded['data'] as Map<String, dynamic>;
    return data['url'] as String;
  }

  /// One request through the shared pipeline: local rate-limit gate, token
  /// renewal + one retry on 401, 429 bookkeeping, response decoding and logs.
  /// [send] must build a fresh request on every invocation. Headers are built
  /// for each attempt so a retry reads the latest token from [SessionStore].
  Future<Map<String, dynamic>> _send(
    String method,
    String path,
    bool auth, {
    required Uri uri,
    required Future<http.Response> Function(Map<String, String> headers) send,
    Object? requestBody,
    bool json = true,
  }) async {
    final gateKey = RateLimitGate.keyFor(method, path);
    final blocked = rateLimits.blocked(gateKey);
    if (blocked != null) {
      ApiLogger.locallyRateLimited(
        method: method,
        uri: uri,
        wait: blocked.wait,
      );
      throw ApiException.fromResponse(
        429,
        blocked.body,
        retryAfter: blocked.wait,
      );
    }

    final sentToken = auth ? _token : null;
    var response = await _sendAttempt(
      method: method,
      uri: uri,
      auth: auth,
      json: json,
      requestBody: requestBody,
      send: send,
      attempt: 1,
    );

    if (response.statusCode == 401 && sentToken != null) {
      final fresh = await renewAfterUnauthorized(
        sentToken,
        path: path,
        response: response,
      );

      // Exactly one retry. The request logger records this as attempt 2.
      if (fresh != null) {
        response = await _sendAttempt(
          method: method,
          uri: uri,
          auth: auth,
          json: json,
          requestBody: requestBody,
          send: send,
          attempt: 2,
        );
      }
    }

    if (response.statusCode == 429) {
      rateLimits.record(
        gateKey,
        RateLimitGate.parseRetryAfter(response.headers['retry-after']),
        response.body,
      );
    }

    // The push-token call runs at app start, before any other request, and
    // is never renewed: its 401 must not end the shift. The next real request
    // renews the token, and renewal re-registers the device.
    return _decode(
      response,
      authed: sentToken != null && path != _pushTokenPath,
    );
  }

  /// Logs and sends one attempt. Request/response/error entries all inherit
  /// controller and method metadata from [ApiLogContext]'s current Zone.
  Future<http.Response> _sendAttempt({
    required String method,
    required Uri uri,
    required bool auth,
    required bool json,
    required Object? requestBody,
    required Future<http.Response> Function(Map<String, String> headers) send,
    required int attempt,
  }) async {
    final headers = _headers(auth: auth, json: json);
    final stopwatch = Stopwatch()..start();

    ApiLogger.request(
      method: method,
      uri: uri,
      headers: headers,
      body: requestBody,
      attempt: attempt,
    );

    try {
      final response = await _tracked(() => send(headers));
      stopwatch.stop();
      ApiLogger.response(
        method: method,
        uri: uri,
        response: response,
        duration: stopwatch.elapsed,
        attempt: attempt,
      );
      return response;
    } catch (error, stackTrace) {
      stopwatch.stop();
      ApiLogger.failure(
        method: method,
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        duration: stopwatch.elapsed,
        attempt: attempt,
      );
      rethrow;
    }
  }

  /// After a 401 for a request sent with [sentToken]: a token to retry with
  /// (already stored in [SessionStore]), or null to fall through to the
  /// usual 401 handling ([onUnauthorized]). When renewal is deferred
  /// (offline, throttled, server error, or the 401 belongs to a session
  /// that has since been replaced) the session is kept and the reason is
  /// thrown instead. Public for requests made outside this client
  /// (`uploadWithProgress`).
  static Future<String?> renewAfterUnauthorized(
    String sentToken, {
    required String path,
    required http.Response response,
  }) async {
    final renewal = tokenRenewal;
    if (renewal == null || _noRenewalPaths.contains(path)) return null;
    try {
      return await renewal.renewFor(sentToken);
    } on TokenRenewalDeferred catch (deferred) {
      final cause = deferred.cause;
      if (cause is ApiException ||
          cause is SocketException ||
          cause is TimeoutException ||
          cause is http.ClientException) {
        rethrow;
      }
      throw ApiException.fromResponse(response.statusCode, response.body);
    }
  }

  Map<String, dynamic> _decode(http.Response response, {required bool authed}) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return {};
      final decoded = jsonDecode(response.body);
      return decoded is Map<String, dynamic> ? decoded : {'data': decoded};
    }

    final error = ApiException.fromResponse(
      response.statusCode,
      response.body,
      retryAfter: response.statusCode == 429
          ? RateLimitGate.parseRetryAfter(response.headers['retry-after'])
          : null,
    );

    if (authed) {
      if (error.isUnauthenticated) {
        onUnauthorized?.call();
      } else if (error.isForbidden && error.code != null) {
        onForbidden?.call(error.code!);
      }
    }

    throw error;
  }

  /// [send], noting in [ConnectionStatus] whether the request reached the
  /// server (an answer of any status) or never got one (no connection, DNS,
  /// TLS, timeout).
  static Future<http.Response> _tracked(
    Future<http.Response> Function() send,
  ) async {
    try {
      final response = await send();
      ConnectionStatus.offline.value = false;
      return response;
    } on Object catch (error) {
      if (error is SocketException ||
          error is TimeoutException ||
          error is HandshakeException ||
          error is http.ClientException) {
        ConnectionStatus.offline.value = true;
      }
      rethrow;
    }
  }
}
