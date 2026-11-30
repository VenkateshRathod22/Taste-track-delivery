import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/auth/firebase_phone_auth.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/network/api_client.dart';
import '../../../core/session/session_service.dart';
import '../../../core/state/rider_state.dart';
import '../controllers/account_deletion_controller.dart';
import 'account_deletion.dart';

/// "12 Oct 2026" in the app's language.
String formatDeletionDate(DateTime date) =>
    DateFormat.yMMMd(Get.locale?.toLanguageTag()).format(date.toLocal());

/// `/api/account/delete-request` + phone re-auth (docs/ACCOUNT_DELETION.md).
class AccountDeletionRepository implements AccountDeletionGateway {
  AccountDeletionRepository({AuthRepository? auth, ApiClient? apiClient})
      : _auth = auth ?? Get.find<AuthRepository>(),
        _api = apiClient ?? ApiClient();

  final AuthRepository _auth;
  final ApiClient _api;

  static const _path = '/api/account/delete-request';

  DateTime? _scheduledFor;

  AccountDeletionSummary _parse(Map<String, dynamic> response) =>
      AccountDeletionSummary.fromJson(
          Map<String, dynamic>.from(response['data'] as Map));

  @override
  Future<AccountDeletionSummary> fetchSummary() async =>
      _parse(await _api.get(_path));

  @override
  Future<AccountDeletionSummary> requestDeletion(
      {required bool forfeitWallet, String? reason}) async {
    final idToken = await _auth.freshIdToken();
    final summary = _parse(await _api.post(_path, body: {
      'id_token': idToken,
      'forfeit_wallet': forfeitWallet,
      if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim(),
    }));
    _scheduledFor = summary.scheduledFor;
    return summary;
  }

  @override
  Future<AccountDeletionSummary> cancelDeletion() async {
    final summary = _parse(await _api.delete(_path));
    try {
      await _auth.refreshUser();
    } catch (_) {}
    return summary;
  }

  @override
  Future<RiderCodeSent?> startReauthentication() =>
      _auth.startReauthentication();

  @override
  Future<void> confirmReauthentication(String verificationId, String smsCode) =>
      _auth.confirmReauthentication(verificationId, smsCode);

  /// Goes offline, signs out and says when the account goes.
  @override
  Future<void> signOut() async {
    await SessionService.to.signOut();
    final date = _scheduledFor;
    if (date != null) {
      RiderState.toast(l10n.accountDeleteScheduledToast(formatDeletionDate(date)));
    }
  }

  @override
  String describeError(Object error) =>
      l10n.authError(AuthRepository.errorKey(error));
}
