import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../config/app_config_controller.dart';
import '../models/auth_user.dart';
import '../network/api_client.dart';
import '../network/api_exception.dart';
import '../network/token_renewal.dart';
import '../notifications/notification_service.dart';
import '../session/session_store.dart';
import 'firebase_phone_auth.dart';
import '../realtime/rider_realtime_service.dart';

class AuthRepository extends GetxService {
  AuthRepository(
      {required SessionStore session,
      ApiClient? api,
      FirebasePhoneAuth? phoneAuth})
      : _session = session,
        _api = api ?? ApiClient(),
        _phoneAuth = phoneAuth ?? FirebasePhoneAuth();

  final SessionStore _session;
  final ApiClient _api;
  final FirebasePhoneAuth _phoneAuth;

  /// Server calls made while signing out must never hold the rider on a
  /// spinner — the local sign-out happens regardless.
  static const _signOutTimeout = Duration(seconds: 6);

  bool get isSignedIn => _session.isSignedIn;
  AuthUser? get user => _session.user;

  /// [onLateSignIn] / [onLateError]: Android read the SMS by itself after
  /// the code screen appeared; the app login is finished here.
  Future<RiderCodeSent?> sendCode(String phoneE164,
          {int? resendToken,
          void Function(AuthUser user)? onLateSignIn,
          void Function(Object error)? onLateError}) =>
      _phoneAuth.sendCode(phoneE164,
          resendToken: resendToken,
          onLateVerified: () async {
            try {
              onLateSignIn?.call(await exchangeFirebaseToken());
            } catch (error) {
              onLateError?.call(error);
            }
          },
          onLateError: onLateError);

  /// Re-proves the phone number before an account deletion.
  Future<RiderCodeSent?> startReauthentication() =>
      _phoneAuth.startReauthentication();

  Future<void> confirmReauthentication(String verificationId, String code) =>
      _phoneAuth.confirmReauthentication(verificationId, code);

  /// Reloads the signed-in user (e.g. after cancelling a deletion).
  Future<AuthUser> refreshUser() async {
    final response = await _api.get('/api/auth/me');
    final fresh =
        AuthUser.fromJson(Map<String, dynamic>.from(response['data'] as Map));
    await _session.saveUser(fresh);
    return fresh;
  }

  /// A Firebase ID token minted now (`auth_time` recent after re-auth).
  Future<String> freshIdToken() => _phoneAuth.idToken();

  /// Returns the signed-in rider, or null while a code still has to be typed.
  Future<AuthUser> confirmCode(String verificationId, String code) async {
    await _phoneAuth.confirmCode(verificationId, code);
    return exchangeFirebaseToken();
  }

  /// Trades the Firebase ID token for an API token on a delivery account.
  Future<AuthUser> exchangeFirebaseToken() async {
    try {
      final response =
          await _api.post('/api/auth/firebase', auth: false, body: {
        'id_token': await _phoneAuth.idToken(),
        'device_name': Platform.isIOS ? 'rider-ios' : 'rider-android',
        'role': 'delivery',
      });
      final data = response['data'] as Map<String, dynamic>;
      final user =
          AuthUser.fromJson(Map<String, dynamic>.from(data['user'] as Map));
      await _session.saveSession(
          token: data['access_token'] as String, user: user);

      if (Get.isRegistered<NotificationService>()) {
        unawaited(Get.find<NotificationService>().registerCurrentToken());
      }
      // The rider's own market may differ from the anonymous one.
      if (Get.isRegistered<AppConfigController>()) {
        unawaited(Get.find<AppConfigController>().refresh());
      }
      return user;
    } catch (_) {
      // Drop the Firebase session so the rider can retry with another number.
      try {
        await _phoneAuth.signOut();
      } catch (_) {}
      rethrow;
    }
  }

  /// Firebase errors that say "try again later" rather than "this rider
  /// can't sign in": renewal is deferred and the session kept.
  static const _transientFirebaseCodes = {
    'network-request-failed',
    'too-many-requests',
    'internal-error',
    'unknown',
  };

  /// True while [signOut] runs: its clean-up calls may 401 on a dead token,
  /// and that must not mint a new one behind the sign-out.
  bool _signingOut = false;

  /// Silent renewal after a 401 (installed as [ApiClient.tokenRenewal] by
  /// `SessionService.attach`): trades a fresh Firebase ID token for a new API
  /// token with the same payload sign-in uses. Same account, same role;
  /// Firebase stays signed in and nothing else about the session changes.
  ///
  /// Returns the new token, or null when the rider has to sign in again (no
  /// Firebase user, Firebase refused, the server refused). Banned /
  /// wrong-role answers go through [ApiClient.onForbidden] first so the rider
  /// sees why. Throws [TokenRenewalDeferred] when it can't tell right now
  /// (offline, 5xx, throttled), so the session — and an online shift —
  /// survives a flaky connection.
  Future<String?> renewSession(String staleToken) async {
    if (_signingOut || _session.accessToken == null) return null;

    final String idToken;
    try {
      idToken = await _phoneAuth.idToken();
    } on FirebaseAuthException catch (error) {
      if (_transientFirebaseCodes.contains(error.code)) {
        throw TokenRenewalDeferred(error);
      }
      return null;
    }

    final Map<String, dynamic> response;
    try {
      response = await _api.post('/api/auth/firebase', auth: false, body: {
        'id_token': idToken,
        'device_name': Platform.isIOS ? 'rider-ios' : 'rider-android',
        'role': 'delivery',
      });
    } on ApiException catch (error) {
      final status = error.statusCode ?? 0;
      if (status == 429 || status >= 500) throw TokenRenewalDeferred(error);
      final code = error.code;
      if (code == 'account_banned' || code == 'wrong_role') {
        ApiClient.onForbidden?.call(code!);
      }
      return null;
    } catch (error) {
      // No answer at all (offline, timeout).
      throw TokenRenewalDeferred(error);
    }

    final data = response['data'];
    if (data is! Map) return null;
    final token = data['access_token'];
    final userJson = data['user'];
    if (token is! String || token.isEmpty || userJson is! Map) return null;
    final fresh = AuthUser.fromJson(Map<String, dynamic>.from(userJson));

    // Signed out (or into another account) while this was in flight: the
    // new token belongs to nobody — don't resurrect the old session, and
    // don't let the waiting requests retry as someone else.
    final current = _session.accessToken;
    if (_signingOut || current == null) return null;
    if (current != staleToken) {
      throw const TokenRenewalDeferred(StaleSessionToken());
    }
    final previous = _session.user;
    if (previous != null && previous.id != fresh.id) return null;

    await _session.saveSession(token: token, user: fresh);

    // Same as after a sign-in: tie this device's push token to the session.
    if (Get.isRegistered<NotificationService>()) {
      unawaited(Get.find<NotificationService>().registerCurrentToken());
    }
    return token;
  }

  /// Ends the session. With [remote] the server token and push token are
  /// revoked first (bounded by a short timeout); either way the device's FCM
  /// token is deleted, Firebase is signed out and the local session cleared.
  /// Never throws.
  Future<void> signOut({bool remote = true}) async {
    _signingOut = true;
    try {
      await _signOut(remote: remote);
    } finally {
      _signingOut = false;
    }
  }

  Future<void> _signOut({required bool remote}) async {
    // Close the live feeds first: their channels were granted to this rider.
    try {
      if (Get.isRegistered<RiderRealtimeService>()) {
        await Get.find<RiderRealtimeService>().stop();
      }
    } catch (_) {}
    if (remote) {
      try {
        if (Get.isRegistered<NotificationService>()) {
          await Get.find<NotificationService>()
              .clearToken()
              .timeout(_signOutTimeout);
        }
      } catch (_) {}
      try {
        await _api.delete('/api/auth/logout', timeout: _signOutTimeout);
      } catch (_) {}
    }
    // Local even when the server is unreachable: this device must stop
    // receiving the previous rider's job pushes.
    if (Get.isRegistered<NotificationService>()) {
      await Get.find<NotificationService>().deleteLocalToken();
    }
    try {
      await _phoneAuth.signOut();
    } catch (_) {}
    await _session.clearSession();
  }

  /// Turns Firebase and API errors into a sentence a rider can act on. Returns
  /// a localisation key the screen resolves with `l10n.authError(key)`, or the
  /// server's own (already localised) message.
  static String errorKey(Object error) {
    if (error is FirebaseAuthException) {
      return switch (error.code) {
        'invalid-phone-number' => 'authErrorInvalidPhone',
        'invalid-verification-code' => 'authErrorWrongCode',
        'requires-recent-login' => 'accountDeleteReauthNeeded',
        'session-expired' => 'authErrorCodeExpired',
        'too-many-requests' => 'authErrorTooMany',
        'network-request-failed' => 'errorOffline',
        // Anything else: Firebase's own sentence, so the real cause shows.
        _ => _firebaseMessage(error),
      };
    }
    if (error is FirebaseException) return _firebaseMessage(error);
    if (error is PlatformException) {
      final message = error.message?.trim();
      if (message != null && message.isNotEmpty) return message;
    }
    if (error is ApiException) {
      switch (error.code) {
        case 'wrong_role':
          return 'authErrorWrongAccount';
        case 'account_banned':
          return 'authErrorBanned';
      }
      return error.serverMessage ?? 'authErrorGeneric';
    }
    if (error is SocketException || error is TimeoutException) {
      return 'errorOffline';
    }
    return 'authErrorGeneric';
  }

  static String _firebaseMessage(FirebaseException error) {
    final message = error.message?.trim();
    return message == null || message.isEmpty ? 'authErrorGeneric' : message;
  }
}
