import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../core/i18n/l10n.dart';
import '../../core/models/rider_profile.dart';
import '../../core/navigation/app_nav.dart';
import '../../core/routes/app_routes.dart';
import '../../core/session/session_service.dart';
import '../../core/theme/rider_colors.dart';
import '../../core/widgets/rider_ui.dart';

/// Where an application stands and how the rider moves through it.
abstract final class OnboardingFlow {
  static const totalSteps = 5;

  static const _routes = {
    1: AppRoutes.personalInfo,
    2: AppRoutes.vehicle,
    3: AppRoutes.documents,
    4: AppRoutes.payout,
  };

  /// The first step that still needs the rider: something missing, or a
  /// document the team rejected. Falls back to the payout step (submit).
  static int stepToFix(RiderProfile profile) {
    final missing = profile.missing;
    if (missing.containsKey('personal') || missing.containsKey('zone')) {
      return 1;
    }
    if (missing.containsKey('vehicle')) return 2;
    if (missing.containsKey('documents') ||
        profile.rejectedDocuments.isNotEmpty) {
      return 3;
    }
    if (missing.containsKey('payout')) return 4;
    // A rejection with nothing specific flagged: review from the top.
    return profile.isRejected ? 1 : 4;
  }

  /// Sends the rider wherever their account is. Approved and suspended
  /// accounts go to the app; a submitted or rejected application shows the
  /// review screen; a draft resumes at its first unfinished step.
  static Future<void> resume(RiderProfile profile) {
    if (profile.isApproved || profile.isSuspended) return AppNav.toMain();
    if (profile.isUnderReview || profile.isRejected) {
      return AppNav.offAllNamed(AppRoutes.underReview);
    }
    return goToStep(stepToFix(profile));
  }

  static Future<void> goToStep(int step) =>
      AppNav.offAllNamed(_routes[step] ?? AppRoutes.personalInfo);

  /// Back from [step]: pops when the previous step is underneath, otherwise
  /// (the app resumed mid-application) opens it.
  static void back(int step) {
    final navigator = Get.key.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
    } else if (step > 1) {
      goToStep(step - 1);
    }
  }

  /// Asks first, then signs out and returns to the sign-in screen.
  static Future<void> confirmSignOut({String? body}) async {
    final context = Get.context;
    if (context == null) return;
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: RiderColors.surface,
        title: Text(l10n.onbSignOutTitle,
            style: rText(size: 17, weight: FontWeight.w800)),
        content: Text(body ?? l10n.onbSignOutBody,
            style: rText(
                size: 13.5,
                weight: FontWeight.w500,
                color: RiderColors.muted,
                height: 1.45)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.onbCancel,
                style: rText(
                    size: 14, weight: FontWeight.w700, color: RiderColors.ink)),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.actionSignOut,
                style: rText(
                    size: 14,
                    weight: FontWeight.w800,
                    color: RiderColors.danger)),
          ),
        ],
      ),
    );
    if (ok == true) await signOut();
  }

  /// Goes offline, revokes the session and clears everything rider-specific
  /// (see [SessionService.signOut]).
  static Future<void> signOut() => SessionService.to.signOut();
}

/// Opens a date picker for a rider's date of birth (16+ years old).
Future<DateTime?> pickDateOfBirth(BuildContext context, DateTime? current) {
  final now = DateTime.now();
  final latest = DateTime(now.year - 16, now.month, now.day);
  final initial = current != null && !current.isAfter(latest)
      ? current
      : DateTime(now.year - 25, now.month, now.day);
  return showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(now.year - 80),
    lastDate: latest,
    initialEntryMode: DatePickerEntryMode.calendarOnly,
    initialDatePickerMode: DatePickerMode.year,
  );
}

/// A date of birth for display in the rider's language.
String formatDateOfBirth(BuildContext context, DateTime date) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
        .format(date);

/// `yyyy-MM-dd` for the API.
String apiDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
