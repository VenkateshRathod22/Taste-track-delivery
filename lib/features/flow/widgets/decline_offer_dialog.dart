import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';

/// How the rider passed on an offer.
enum DeclineChoice {
  /// Not now: hidden for a few minutes, offered again if still free (the
  /// server's "missed" cooldown).
  skip,

  /// No: never offered to this rider again.
  decline,
}

/// "Pass on this job?" — asked before an offer is dropped from a single tap
/// (the ✕ on a pool card, Decline on the offer notification), with the soft
/// and the permanent way out spelled out.
abstract final class DeclineOfferDialog {
  static Future<DeclineChoice?> show(RiderJob job) => Get.dialog<DeclineChoice>(
        AlertDialog(
          backgroundColor: RiderColors.surface,
          title: Text(l10n.declineOfferTitle,
              style: rText(size: 17, weight: FontWeight.w800)),
          content: Text(l10n.declineOfferBody,
              style: rText(
                  size: 13.5,
                  weight: FontWeight.w500,
                  color: RiderColors.muted,
                  height: 1.45)),
          actionsOverflowDirection: VerticalDirection.down,
          actionsOverflowButtonSpacing: 4,
          actions: [
            TextButton(
                onPressed: () => AppNav.pop<DeclineChoice>(),
                child: Text(l10n.onbCancel,
                    style: rText(
                        size: 14,
                        weight: FontWeight.w700,
                        color: RiderColors.ink))),
            TextButton(
                onPressed: () => AppNav.pop(DeclineChoice.skip),
                child: Text(l10n.declineOfferSkip,
                    style: rText(
                        size: 14,
                        weight: FontWeight.w700,
                        color: RiderColors.primaryStrong))),
            TextButton(
                onPressed: () => AppNav.pop(DeclineChoice.decline),
                child: Text(l10n.declineOfferNever,
                    style: rText(
                        size: 14,
                        weight: FontWeight.w800,
                        color: RiderColors.danger))),
          ],
        ),
      );
}
