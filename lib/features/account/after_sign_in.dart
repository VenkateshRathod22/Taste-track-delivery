import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../core/auth/auth_repository.dart';
import '../../core/i18n/l10n.dart';
import '../../core/notifications/push_permission_prompt.dart';
import '../../core/state/rider_state.dart';
import 'data/account_deletion_repository.dart';

bool _offeredThisRun = false;

/// Once the rider reaches the main shell: a deletion still in its grace
/// period is offered for cancelling, then the notification explainer.
Future<void> runAfterSignIn() async {
  final scheduled = Get.isRegistered<AuthRepository>()
      ? Get.find<AuthRepository>().user?.deletionScheduledFor
      : null;
  if (scheduled != null && !_offeredThisRun) {
    _offeredThisRun = true;
    await _offerToKeepAccount(scheduled);
  }
  await PushPermissionPrompt.maybeAsk();
}

Future<void> _offerToKeepAccount(DateTime scheduled) async {
  final context = Get.context;
  if (context == null || !context.mounted) return;

  final choice = await RapidDialog.alert(
    context: context,
    title: l10n.accountDeletePromptTitle,
    icon: PhosphorIconsRegular.userMinus,
    body: Text(l10n.accountDeletePromptBody(formatDeletionDate(scheduled)),
        style: RapidTextStyles.body),
    primaryLabel: l10n.accountDeleteKeepButton,
    linkLabel: l10n.accountDeleteContinueButton,
  );
  if (choice != 0) return;

  try {
    await AccountDeletionRepository().cancelDeletion();
    RiderState.toast(l10n.accountDeleteCancelled);
  } catch (error) {
    RiderState.toast(l10n.authError(AuthRepository.errorKey(error)));
  }
}
