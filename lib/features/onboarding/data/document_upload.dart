import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../core/config/api_config.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/session/session_store.dart';

/// Multipart upload to `/api/uploads` that reports how much has been sent,
/// so a slow connection shows a moving bar rather than a frozen spinner.
/// Returns what to send back as the document: the private path, or the
/// public URL.
Future<String> uploadWithProgress(
  File file, {
  required String folder,
  void Function(double fraction)? onProgress,
}) async {
  final uri = Uri.parse('${ApiConfig.baseUrl}/api/uploads');
  String? currentToken() => Get.isRegistered<SessionStore>()
      ? Get.find<SessionStore>().accessToken
      : null;

  // Built per attempt: a streamed request can only be sent once, and a retry
  // after token renewal needs the new Authorization header.
  Future<http.Response> send() async {
    final multipart = http.MultipartRequest('POST', uri)
      ..fields['folder'] = folder
      ..files.add(await http.MultipartFile.fromPath('file', file.path));
    final total = multipart.contentLength;
    final body = multipart.finalize(); // also sets the multipart content type

    final token = currentToken();
    final request = http.StreamedRequest('POST', uri)
      ..contentLength = total
      ..headers.addAll(multipart.headers)
      ..headers['Accept'] = 'application/json';
    final language = Get.locale?.languageCode;
    if (language != null) request.headers['Accept-Language'] = language;
    if (token != null) request.headers['Authorization'] = 'Bearer $token';

    var sent = 0;
    body.listen(
      (chunk) {
        sent += chunk.length;
        if (total > 0) onProgress?.call((sent / total).clamp(0.0, 1.0));
        request.sink.add(chunk);
      },
      onError: request.sink.addError,
      onDone: request.sink.close,
      cancelOnError: true,
    );

    return http.Response.fromStream(
        await request.send().timeout(const Duration(seconds: 90)));
  }

  final sentToken = currentToken();
  var response = await send();
  // Same session handling as every other call: an expired token is renewed
  // silently and the upload retried once.
  if (response.statusCode == 401 && sentToken != null) {
    final fresh = await ApiClient.renewAfterUnauthorized(sentToken,
        path: '/api/uploads', response: response);
    if (fresh != null) {
      onProgress?.call(0);
      response = await send();
    }
  }
  if (response.statusCode < 200 || response.statusCode >= 300) {
    final error = ApiException.fromResponse(response.statusCode, response.body);
    if (sentToken != null) {
      if (response.statusCode == 401) ApiClient.onUnauthorized?.call();
      if (response.statusCode == 403 && error.code != null) {
        ApiClient.onForbidden?.call(error.code!);
      }
    }
    throw error;
  }
  final decoded = jsonDecode(response.body);
  final data = decoded is Map ? decoded['data'] : null;
  // Private folders (rider documents) are referenced by their disk path;
  // the signed URL that comes with it expires.
  final url = data is Map
      ? (data['private'] == true ? data['path'] : null) ??
          data['url'] ??
          data['path']
      : null;
  if (url is! String || url.isEmpty) {
    throw ApiException.fromResponse(response.statusCode, response.body);
  }
  return url;
}
