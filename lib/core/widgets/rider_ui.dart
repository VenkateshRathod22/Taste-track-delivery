import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:phosphor_icons/phosphor_icons.dart';

import '../i18n/l10n.dart';
import '../location/location_reporter.dart';
import '../models/route_stop.dart';
import '../theme/rider_colors.dart';

/// True for right-to-left languages (Arabic, Urdu, ...) — generalises what
/// used to be a hard-coded `languageCode == 'ar'` check so every bundled RTL
/// language gets the same treatment (direction, fonts, letter-spacing).
/// Uses intl's own CLDR-backed list rather than hand-maintaining one.
bool get isRtlLanguage => Bidi.isRtlLanguage(Get.locale?.languageCode ?? 'en');

/// Plus Jakarta Sans only covers Latin, so non-Latin scripts
/// need a fallback family with the right glyphs. Arabic and Urdu additionally
/// get `letterSpacing` zeroed in [rText] since tracking breaks letter joining
/// in both scripts.
List<String>? get _scriptFallback {
  switch (Get.locale?.languageCode) {
    case 'ar':
      return [GoogleFonts.notoKufiArabic().fontFamily!];
    case 'ur':
      return [GoogleFonts.notoNastaliqUrdu().fontFamily!];
    case 'hi':
      return [GoogleFonts.notoSansDevanagari().fontFamily!];
    default:
      return null;
  }
}

TextStyle rText({
  double size = 14,
  FontWeight weight = FontWeight.w600,
  Color? color,
  double height = 1.3,
  double letterSpacing = 0,
}) =>
    GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? RiderColors.ink,
      height: height,
      letterSpacing: isRtlLanguage ? 0 : letterSpacing,
    ).copyWith(fontFamilyFallback: _scriptFallback);

/// Numbers (amounts, quantities, order numbers, phones): the body font,
/// with tabular figures so digits line up in columns and totals.
TextStyle rMono({
  double size = 14,
  FontWeight weight = FontWeight.w600,
  Color? color,
}) =>
    GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? RiderColors.ink,
      fontFeatures: const [FontFeature.tabularFigures()],
    ).copyWith(fontFamilyFallback: _scriptFallback);

class RiderPageHeader extends StatelessWidget {
  const RiderPageHeader({
    super.key,
    this.title,
    this.leading,
    this.trailing,
    this.child,
  });

  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: RiderColors.surface,
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.paddingOf(context).top + 14, 20, 12),
      child: child ??
          Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 12)],
              if (title != null)
                Expanded(
                  child: Text(
                    title!,
                    style: rText(
                        size: 21,
                        weight: FontWeight.w800,
                        letterSpacing: -0.02 * 21),
                  ),
                )
              else
                const Spacer(),
              if (trailing != null) trailing!,
            ],
          ),
    );
  }
}

class RiderIconBtn extends StatelessWidget {
  const RiderIconBtn({
    super.key,
    required this.icon,
    this.onTap,
    this.soft = false,
    this.plain = false,
    this.dot = false,
    this.size = 40,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool soft;
  final bool plain;
  final bool dot;
  final double size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: plain
              ? Colors.transparent
              : soft
                  ? RiderColors.primarySoft
                  : RiderColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: plain || soft ? null : Border.all(color: RiderColors.border),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            PhosphorIcon(
              icon,
              size: 20,
              color: soft ? RiderColors.primary : RiderColors.ink,
            ),
            if (dot)
              PositionedDirectional(
                top: 9,
                end: 9,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: RiderColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

enum RiderBadgeVariant {
  primary,
  soft,
  success,
  warning,
  neutral,
  cod,
  prepaid
}

class RiderBadge extends StatelessWidget {
  const RiderBadge({
    super.key,
    required this.label,
    this.variant = RiderBadgeVariant.neutral,
    this.icon,
  });

  final String label;
  final RiderBadgeVariant variant;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (variant) {
      RiderBadgeVariant.primary => (RiderColors.primary, RiderColors.onPrimary),
      RiderBadgeVariant.soft => (
          RiderColors.primarySoft,
          RiderColors.primaryStrong
        ),
      RiderBadgeVariant.success => (
          RiderColors.successSoft,
          RiderColors.successText
        ),
      RiderBadgeVariant.warning => (
          RiderColors.warningSoft,
          RiderColors.warning
        ),
      RiderBadgeVariant.neutral => (RiderColors.field, RiderColors.muted),
      RiderBadgeVariant.cod => (RiderColors.codBg, RiderColors.codText),
      RiderBadgeVariant.prepaid => (
          RiderColors.successSoft,
          RiderColors.successText
        ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            PhosphorIcon(icon!, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(label,
              style: rText(size: 11, weight: FontWeight.w700, color: fg)),
        ],
      ),
    );
  }
}

class RiderPrimaryBtn extends StatelessWidget {
  const RiderPrimaryBtn({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.ghost = false,
    this.success = false,
    this.small = false,
    this.expand = true,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool ghost;
  final bool success;
  final bool small;
  final bool expand;

  /// Shows a spinner and ignores taps while a request is in flight.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || loading;
    final base = ghost
        ? RiderColors.field
        : success
            ? RiderColors.success
            : RiderColors.primary;
    final bg = disabled && !loading ? base.withValues(alpha: 0.45) : base;
    final fg = ghost ? RiderColors.ink : RiderColors.onPrimary;
    final child = Material(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: disabled ? null : onPressed,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: small ? 11 : 13, horizontal: small ? 14 : 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            children: [
              if (loading) ...[
                SizedBox(
                    width: 16,
                    height: 16,
                    child:
                        CircularProgressIndicator(strokeWidth: 2, color: fg)),
                const SizedBox(width: 9),
              ] else if (icon != null) ...[
                PhosphorIcon(icon!, size: small ? 15 : 17, color: fg),
                const SizedBox(width: 7),
              ],
              Flexible(
                child: Text(label,
                    overflow: TextOverflow.ellipsis,
                    style: rText(
                        size: small ? 13 : 14,
                        weight: FontWeight.w800,
                        color: fg)),
              ),
            ],
          ),
        ),
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: child) : child;
  }
}

class RiderStickyFooter extends StatelessWidget {
  const RiderStickyFooter({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 14, 20, 14 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: RiderColors.surface.withValues(alpha: 0.92),
        border: Border(top: BorderSide(color: RiderColors.border)),
      ),
      child: child,
    );
  }
}

class RiderMLabel extends StatelessWidget {
  const RiderMLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 6, 22, 8),
      child: Text(
        label.toUpperCase(),
        style: rText(
            size: 12,
            weight: FontWeight.w700,
            color: RiderColors.muted,
            letterSpacing: 0.04 * 12),
      ),
    );
  }
}

class RiderSectionTitle extends StatelessWidget {
  const RiderSectionTitle(
      {super.key, required this.title, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
      child: Row(
        children: [
          Text(title,
              style: rText(
                  size: 16,
                  weight: FontWeight.w800,
                  letterSpacing: -0.01 * 16)),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text(
                action!,
                style: rText(
                    size: 13,
                    weight: FontWeight.w700,
                    color: RiderColors.primaryStrong),
              ),
            ),
        ],
      ),
    );
  }
}

class RiderCard extends StatelessWidget {
  const RiderCard({
    super.key,
    required this.child,
    this.margin = const EdgeInsets.fromLTRB(20, 0, 20, 12),
    this.padding,
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: RiderColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor ?? RiderColors.border),
        ),
        child: child,
      ),
    );
  }
}

class RiderOnlineBar extends StatelessWidget {
  const RiderOnlineBar(
      {super.key, required this.online, required this.onToggle});

  final bool online;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: AlignmentDirectional.centerStart,
            end: AlignmentDirectional.centerEnd,
            colors: online
                ? [RiderColors.success, RiderColors.onlineDeep]
                : [RiderColors.offlineStart, RiderColors.offlineEnd],
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: RiderColors.onPrimary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Center(
                child: PhosphorIcon(
                  PhosphorIconsFill.lightning,
                  size: 22,
                  color:
                      RiderColors.onPrimary.withValues(alpha: online ? 1 : 0.7),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    online
                        ? context.l10n.coreOnlineTitle
                        : context.l10n.coreOfflineTitle,
                    style: rText(
                        size: 17,
                        weight: FontWeight.w800,
                        color: RiderColors.onPrimary),
                  ),
                  Text(
                    online
                        ? context.l10n.onlineSubtitle
                        : context.l10n.coreOfflineSubtitle,
                    style: rText(
                        size: 12,
                        weight: FontWeight.w500,
                        color: RiderColors.onPrimary.withValues(alpha: 0.85)),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 60,
              height: 34,
              decoration: BoxDecoration(
                color: RiderColors.onPrimary.withValues(alpha: 0.28),
                borderRadius: BorderRadius.circular(999),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: online
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  width: 28,
                  height: 28,
                  margin: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                      color: RiderColors.onPrimary, shape: BoxShape.circle),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RiderTodayStrip extends StatelessWidget {
  const RiderTodayStrip({super.key, required this.cells});

  /// (value, label, monospace) per cell.
  final List<(String, String, bool)> cells;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      child: Row(
        children: [
          for (var i = 0; i < cells.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            _cell(cells[i].$1, cells[i].$2, mono: cells[i].$3),
          ],
        ],
      ),
    );
  }

  Widget _cell(String value, String label, {required bool mono}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
        decoration: BoxDecoration(
          color: RiderColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: RiderColors.border),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: mono
                    ? rMono(size: 16, weight: FontWeight.w700)
                    : rText(size: 17, weight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: rText(
                  size: 10,
                  weight: FontWeight.w500,
                  color: RiderColors.muted,
                  height: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}

class RiderRouteStop extends StatelessWidget {
  const RiderRouteStop({
    super.key,
    required this.name,
    required this.address,
    required this.isPickup,
    this.eta,
    this.showLine = true,
  });

  final String name;
  final String address;
  final bool isPickup;
  final String? eta;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            child: Column(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: isPickup ? RiderColors.primarySoft : RiderColors.ink,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: PhosphorIcon(
                      isPickup
                          ? PhosphorIconsFill.storefront
                          : PhosphorIconsFill.flag,
                      size: 12,
                      color:
                          isPickup ? RiderColors.primary : RiderColors.surface,
                    ),
                  ),
                ),
                if (showLine)
                  Expanded(
                    child: CustomPaint(
                      painter: _DashedLinePainter(),
                      size: const Size(1.5, double.infinity),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: showLine ? 14 : 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name,
                            style: rText(size: 13.5, weight: FontWeight.w700)),
                        Text(address,
                            style: rText(
                                size: 12,
                                weight: FontWeight.w500,
                                color: RiderColors.muted)),
                      ],
                    ),
                  ),
                  if (eta != null)
                    Text(eta!,
                        style: rText(
                            size: 11.5,
                            weight: FontWeight.w600,
                            color: RiderColors.muted)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = RiderColors.border
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    const dash = 4.0;
    double y = 0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, y + dash), paint);
      y += dash * 2;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class RiderMetaChip extends StatelessWidget {
  const RiderMetaChip(
      {super.key,
      required this.label,
      required this.icon,
      this.prepaid = false});

  final String label;
  final IconData icon;
  final bool prepaid;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: prepaid ? RiderColors.successSoft : RiderColors.field,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(icon,
              size: 13,
              color: prepaid ? RiderColors.successText : RiderColors.muted),
          const SizedBox(width: 5),
          Text(
            label,
            style: rText(
              size: 11.5,
              weight: FontWeight.w700,
              color: prepaid ? RiderColors.successText : RiderColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class RiderProgressStep extends StatelessWidget {
  const RiderProgressStep({
    super.key,
    required this.title,
    required this.subtitle,
    required this.state,
    this.showLine = true,
    this.isPickup = false,
  });

  final String title;
  final String subtitle;
  final RouteStopState state;
  final bool showLine;
  final bool isPickup;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, IconData icon) = switch (state) {
      RouteStopState.done => (
          RiderColors.success,
          RiderColors.onPrimary,
          PhosphorIconsBold.check
        ),
      RouteStopState.current => (
          isPickup ? RiderColors.primary : RiderColors.primary,
          RiderColors.onPrimary,
          isPickup
              ? PhosphorIconsFill.storefront
              : PhosphorIconsFill.magnifyingGlass,
        ),
      RouteStopState.todo => (
          RiderColors.field,
          RiderColors.muted,
          isPickup ? PhosphorIconsRegular.storefront : PhosphorIconsRegular.flag
        ),
    };

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 26,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: bg,
                    shape: BoxShape.circle,
                    border: state == RouteStopState.todo
                        ? Border.all(color: RiderColors.border)
                        : null,
                  ),
                  child: Center(child: PhosphorIcon(icon, size: 14, color: fg)),
                ),
                if (showLine)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: state == RouteStopState.done
                          ? RiderColors.success
                          : RiderColors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: rText(
                      size: 14,
                      weight: FontWeight.w700,
                      color: state == RouteStopState.todo
                          ? RiderColors.muted
                          : RiderColors.ink,
                    ),
                  ),
                  Text(subtitle,
                      style: rText(
                          size: 12,
                          weight: FontWeight.w500,
                          color: RiderColors.muted)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RiderBottomNav extends StatelessWidget {
  const RiderBottomNav(
      {super.key,
      required this.currentIndex,
      required this.onTap,
      this.dots = const {}});

  final int currentIndex;
  final ValueChanged<int> onTap;

  /// Tabs with something unread (a red dot on the icon).
  final Set<int> dots;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabs = [
      (
        PhosphorIconsRegular.squaresFour,
        PhosphorIconsFill.squaresFour,
        l10n.navHome
      ),
      (
        PhosphorIconsRegular.listChecks,
        PhosphorIconsFill.listChecks,
        l10n.navDeliveries
      ),
      (PhosphorIconsRegular.wallet, PhosphorIconsFill.wallet, l10n.navEarnings),
      (PhosphorIconsRegular.user, PhosphorIconsFill.user, l10n.navProfile),
    ];
    return Container(
      height: 66 + MediaQuery.paddingOf(context).bottom,
      decoration: BoxDecoration(
        color: RiderColors.surface,
        border: Border(top: BorderSide(color: RiderColors.border)),
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final tab = tabs[i];
          final active = i == currentIndex;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(i),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      PhosphorIcon(
                        active ? tab.$2 : tab.$1,
                        size: 22,
                        color: active ? RiderColors.primary : RiderColors.muted,
                      ),
                      if (dots.contains(i))
                        PositionedDirectional(
                          top: -1,
                          end: -3,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: RiderColors.danger,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: RiderColors.surface, width: 1.5),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    tab.$3,
                    style: rText(
                      size: 10,
                      weight: active ? FontWeight.w700 : FontWeight.w600,
                      color: active ? RiderColors.primary : RiderColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class RiderSegTabs extends StatelessWidget {
  const RiderSegTabs(
      {super.key,
      required this.labels,
      required this.selected,
      required this.onSelected});

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Row(
        children: List.generate(labels.length, (i) {
          final on = i == selected;
          return Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                  end: i < labels.length - 1 ? 6 : 0),
              child: GestureDetector(
                onTap: () => onSelected(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    color: on ? RiderColors.primary : RiderColors.surface,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                        color: on ? RiderColors.primary : RiderColors.border),
                  ),
                  child: Text(
                    labels[i],
                    textAlign: TextAlign.center,
                    style: rText(
                      size: 12.5,
                      weight: FontWeight.w700,
                      color: on ? RiderColors.onPrimary : RiderColors.ink,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class RiderGradientBalanceCard extends StatelessWidget {
  const RiderGradientBalanceCard({
    super.key,
    required this.label,
    required this.amount,
    this.buttonLabel,
    this.buttonIcon,
    this.onButton,
    this.watermarkIcon = PhosphorIconsFill.wallet,
  });

  final String label;
  final String amount;
  final String? buttonLabel;
  final IconData? buttonIcon;
  final VoidCallback? onButton;
  final IconData watermarkIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        // Glow from the leading top corner (top-right in Arabic).
        gradient: RadialGradient(
          center:
              AlignmentDirectional.topStart.resolve(Directionality.of(context)),
          radius: 1.3,
          colors: [
            RiderColors.primaryGlow,
            RiderColors.primary,
            RiderColors.primaryDeep
          ],
          stops: const [0, 0.45, 1],
        ),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -30,
            bottom: -40,
            child: PhosphorIcon(watermarkIcon,
                size: 150, color: RiderColors.onPrimary.withValues(alpha: 0.1)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: rText(
                      size: 13,
                      weight: FontWeight.w500,
                      color: RiderColors.onPrimary.withValues(alpha: 0.85))),
              const SizedBox(height: 6),
              Text(amount,
                  style: rMono(
                      size: 36,
                      weight: FontWeight.w700,
                      color: RiderColors.onPrimary)),
              if (buttonLabel != null) ...[
                const SizedBox(height: 14),
                Material(
                  color: RiderColors.onPrimary,
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: onButton,
                    borderRadius: BorderRadius.circular(999),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 11),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (buttonIcon != null) ...[
                            PhosphorIcon(buttonIcon!,
                                size: 16, color: RiderColors.primaryDeep),
                            const SizedBox(width: 7),
                          ],
                          Text(
                            buttonLabel!,
                            style: rText(
                                size: 13.5,
                                weight: FontWeight.w800,
                                color: RiderColors.primaryDeep),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Shown when the app can't read the rider's location (permission denied,
/// blocked, or location services off), with the one action that fixes it.
/// Collapses to nothing when location is fine. Re-checks on mount and when
/// the app resumes (e.g. back from Settings) — it never prompts on its own.
class RiderLocationBanner extends StatefulWidget {
  const RiderLocationBanner(
      {super.key, this.margin = const EdgeInsets.fromLTRB(20, 12, 20, 0)});

  final EdgeInsetsGeometry margin;

  @override
  State<RiderLocationBanner> createState() => _RiderLocationBannerState();
}

class _RiderLocationBannerState extends State<RiderLocationBanner> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    LocationReporter.refreshStatus();
    _lifecycle =
        AppLifecycleListener(onResume: () => LocationReporter.refreshStatus());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(() {
      final status = LocationReporter.status.value;
      final (String text, String action, VoidCallback onAction)? content =
          switch (status) {
        LocationAccess.denied => (
            l10n.locBannerDenied,
            l10n.locAllow,
            () => LocationReporter.requestAccess(),
          ),
        LocationAccess.deniedForever => (
            l10n.locBannerDeniedForever,
            l10n.locOpenSettings,
            () => LocationReporter.openSettings(),
          ),
        LocationAccess.serviceOff => (
            l10n.locBannerServiceOff,
            l10n.locTurnOn,
            () => LocationReporter.openSettings(),
          ),
        LocationAccess.granted || LocationAccess.unknown => null,
      };
      if (content == null) return const SizedBox.shrink();
      final (text, action, onAction) = content;
      return Container(
        margin: widget.margin,
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        decoration: BoxDecoration(
          color: RiderColors.warningSoft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            PhosphorIcon(PhosphorIconsFill.mapPinLine,
                size: 20, color: RiderColors.warning),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text,
                  style: rText(
                      size: 12.5,
                      weight: FontWeight.w600,
                      color: RiderColors.warningText,
                      height: 1.4)),
            ),
            const SizedBox(width: 8),
            RiderPrimaryBtn(
                label: action, onPressed: onAction, small: true, expand: false),
          ],
        ),
      );
    });
  }
}
