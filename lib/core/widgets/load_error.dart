import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../i18n/l10n.dart';
import '../network/connection_status.dart';
import '../theme/rider_colors.dart';
import 'rider_ui.dart';

/// The app's two "couldn't load" states, so a failure looks and reads the
/// same on every screen:
///
/// * [LoadErrorPage] — the whole screen (or tab body) has nothing to show.
/// * [LoadErrorInline] — one part failed (a section, a sheet, the next page
///   of a list) while the rest of the screen works.
///
/// Both say "You're offline" when the last request never reached the server
/// ([ConnectionStatus]) and "Something went wrong" otherwise. A screen
/// passes [title] only when the context isn't obvious from where it sits.
/// Empty and not-found states are not errors and keep their own copy.
class LoadErrorPage extends StatelessWidget {
  const LoadErrorPage({super.key, required this.onRetry, this.title});

  /// May return a Future: the button shows a spinner until it completes.
  final FutureOr<void> Function() onRetry;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(() {
      final offline = ConnectionStatus.offline.value;
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 32, 28, 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: RiderColors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: PhosphorIcon(
                      offline
                          ? PhosphorIconsRegular.wifiSlash
                          : PhosphorIconsRegular.cloudWarning,
                      size: 26,
                      color: RiderColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  title ??
                      (offline
                          ? l10n.loadErrorOfflineTitle
                          : l10n.loadErrorFailedTitle),
                  textAlign: TextAlign.center,
                  style: rText(size: 16, weight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  offline
                      ? l10n.loadErrorOfflineBody
                      : l10n.loadErrorFailedBody,
                  textAlign: TextAlign.center,
                  style: rText(
                    size: 13,
                    weight: FontWeight.w500,
                    color: RiderColors.muted,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                _RetryButton(onRetry: onRetry),
              ],
            ),
          ),
        ),
      );
    });
  }
}

/// One failed part of a screen: a slim card with the reason and Retry.
class LoadErrorInline extends StatelessWidget {
  const LoadErrorInline({
    super.key,
    required this.onRetry,
    this.title,
    this.margin = EdgeInsets.zero,
  });

  /// May return a Future: Retry shows a spinner until it completes.
  final FutureOr<void> Function() onRetry;

  /// What failed ("Couldn't load more"); defaults by cause.
  final String? title;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(() {
      final offline = ConnectionStatus.offline.value;
      return Container(
        margin: margin,
        padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 6, 10),
        decoration: BoxDecoration(
          color: RiderColors.field,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: RiderColors.surface,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: PhosphorIcon(
                  offline
                      ? PhosphorIconsRegular.wifiSlash
                      : PhosphorIconsRegular.cloudWarning,
                  size: 17,
                  color: RiderColors.muted,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title ??
                        (offline
                            ? l10n.loadErrorOfflineTitle
                            : l10n.loadErrorInlineTitle),
                    style: rText(size: 13.5, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    offline
                        ? l10n.loadErrorInlineOfflineBody
                        : l10n.loadErrorInlineFailedBody,
                    style: rText(
                      size: 12,
                      weight: FontWeight.w500,
                      color: RiderColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            _RetryButton(onRetry: onRetry, compact: true),
          ],
        ),
      );
    });
  }
}

/// Retry with a spinner while a Future-returning retry runs, so a tap
/// visibly does something even when the screen keeps its error state.
class _RetryButton extends StatefulWidget {
  const _RetryButton({required this.onRetry, this.compact = false});

  final FutureOr<void> Function() onRetry;
  final bool compact;

  @override
  State<_RetryButton> createState() => _RetryButtonState();
}

class _RetryButtonState extends State<_RetryButton> {
  bool _busy = false;

  Future<void> _retry() async {
    if (_busy) return;
    final result = widget.onRetry();
    if (result is! Future) return;
    setState(() => _busy = true);
    try {
      await result;
    } catch (_) {
      // The screen shows the outcome; a failed retry keeps this state.
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (widget.compact) {
      return TextButton(
        onPressed: _busy ? null : _retry,
        style: TextButton.styleFrom(
          foregroundColor: RiderColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          minimumSize: const Size(0, 36),
        ),
        child: _busy
            ? SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: RiderColors.primary),
              )
            : Text(l10n.loadErrorRetry,
                style: rText(
                    size: 13.5,
                    weight: FontWeight.w700,
                    color: RiderColors.primary)),
      );
    }
    return RiderPrimaryBtn(
      label: l10n.loadErrorTryAgain,
      icon: PhosphorIconsBold.arrowClockwise,
      expand: false,
      loading: _busy,
      onPressed: _retry,
    );
  }
}
