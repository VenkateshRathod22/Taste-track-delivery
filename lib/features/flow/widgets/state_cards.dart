import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';

class EmptyStateCard extends StatelessWidget {
  const EmptyStateCard({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return RiderCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      child: Column(
        children: [
          PhosphorIcon(icon, size: 28, color: RiderColors.muted),
          const SizedBox(height: 8),
          Text(text,
              textAlign: TextAlign.center,
              style: rText(
                  size: 13,
                  weight: FontWeight.w500,
                  color: RiderColors.muted,
                  height: 1.45)),
        ],
      ),
    );
  }
}

/// A back arrow that points the right way in Arabic.
class BackBtn extends StatelessWidget {
  const BackBtn({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => RiderIconBtn(
        icon: context.isRtl
            ? PhosphorIconsRegular.arrowRight
            : PhosphorIconsRegular.arrowLeft,
        plain: true,
        onTap: onTap ?? () => Navigator.of(context).maybePop(),
      );
}
