import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../auth/auth_repository.dart';
import '../bindings/main_binding.dart';
import '../i18n/l10n.dart';
import '../navigation/app_nav.dart';
import '../network/api_client.dart';
import '../network/token_renewal.dart';
import '../notifications/notification_service.dart';
import '../notifications/rider_inbox.dart';
import '../state/rider_state.dart';
import 'session_store.dart';

/// Signing out, and what happens when the server ends the session for us.
///
/// * [signOut] — the rider's own sign-out (profile / under-review screens).
///   Re-entrancy safe; [busy] drives the button spinner.
/// * a 401 on any authenticated call → silent token renewal + one retry;
///   only if renewal fails → [expire]: local reset + sign-in.
/// * a 403 with `account_banned` / `wrong_role` → [expire] with a reason;
///   `rider_not_approved` / `rider_suspended` → profile reload + re-route.
class SessionService extends GetxService {
  /// True while [signOut] runs — show a spinner, ignore repeat taps.
  final busy = false.obs;

  bool _expiring = false;
  bool _forbiddenBusy = false;
  DateTime? _lastReroute;

  static const _offlineTimeout = Duration(seconds: 6);

  static SessionService get to => Get.find<SessionService>();

  AuthRepository get _auth => Get.find<AuthRepository>();
  RiderState? get _state =>
      Get.isRegistered<RiderState>() ? Get.find<RiderState>() : null;

  /// Hooks the API client's 401/403 callbacks. Called once at boot.
  SessionService attach() {
    ApiClient.onUnauthorized = () => expire();
    ApiClient.onForbidden = _onForbidden;
    // An expired token is first renewed silently through Firebase and the
    // request retried once; only a failed renewal reaches onUnauthorized.
    ApiClient.tokenRenewal = TokenRenewal(
      renew: (stale) => _auth.renewSession(stale),
      currentToken: () => Get.isRegistered<SessionStore>()
          ? Get.find<SessionStore>().accessToken
          : null,
    );
    return this;
  }

  /// Goes offline (best effort, a few seconds at most), revokes the server
  /// and push tokens, deletes the local FCM token even if the server is
  /// unreachable, resets every piece of rider state and lands on sign-in.
  Future<void> signOut() async {
    if (busy.value || _expiring) return;
    busy.value = true;
    try {
      final state = _state;
      if (state != null && state.isOnline) {
        try {
          await state.repository.setOnline(false).timeout(_offlineTimeout);
        } catch (_) {}
      }
      await _auth.signOut();
      await _finish();
    } catch (error) {
      debugPrint('sign-out: $error');
      await _finish();
    } finally {
      busy.value = false;
    }
  }

  /// The server no longer accepts our token (or the account can't be used):
  /// clear everything locally — no server calls with a dead token — and go
  /// to sign-in with [message] (defaults to "session ended").
  Future<void> expire({String? message}) async {
    if (_expiring || busy.value || !_auth.isSignedIn) return;
    _expiring = true;
    try {
      await _auth.signOut(remote: false);
      await _finish();
      RiderState.toast(message ?? l10n.coreSessionExpired);
    } catch (error) {
      debugPrint('session expiry: $error');
    } finally {
      _expiring = false;
    }
  }

  Future<void> _finish() async {
    NotificationService.maybe?.clearPending();
    // The next rider on this phone mustn't see these notices.
    await RiderInbox.maybe?.clear();
    // Stops polling and location (which forgets its job ids) and clears
    // profile, jobs, earnings and cash.
    _state?.reset();
    await AppNav.toSignIn();
    // The home-tab controllers are linked to the /main route and go with
    // it; once the shell's exit transition is over, force-delete anything
    // still registered so the next rider starts on a clean Home tab.
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      if (!AppNav.isOnMain) MainBinding.deleteAll();
    });
  }

  Future<void> _onForbidden(String code) async {
    switch (code) {
      case 'account_banned':
        await expire(message: l10n.authErrorBanned);
        return;
      case 'wrong_role':
        await expire(message: l10n.authErrorWrongAccount);
        return;
      case 'rider_not_approved':
      case 'rider_suspended':
        await _reroute();
    }
  }

  /// Approval was withdrawn or the rider was suspended: stop offering jobs,
  /// re-read the profile and route. A rider already on the main shell stays
  /// there (the dashboard shows the suspended state).
  Future<void> _reroute() async {
    final state = _state;
    if (state == null || _forbiddenBusy || !_auth.isSignedIn) return;
    // Every poll can 403 while suspended; re-read the profile at most twice
    // a minute.
    final last = _lastReroute;
    if (last != null &&
        DateTime.now().difference(last) < const Duration(seconds: 30)) {
      return;
    }
    _lastReroute = DateTime.now();
    _forbiddenBusy = true;
    try {
      state.available.clear();
      final profile = await state.loadProfile();
      final staysOnMain =
          (profile.isApproved || profile.isSuspended) && AppNav.isOnMain;
      if (!staysOnMain) await AppNav.routeForProfile(profile);
    } catch (error) {
      debugPrint('re-route after 403: $error');
    } finally {
      _forbiddenBusy = false;
    }
  }
}
