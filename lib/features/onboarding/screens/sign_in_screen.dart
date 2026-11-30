import 'package:circle_flags/circle_flags.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/sign_in_controller.dart';
import '../data/legal_links.dart';
import '../widgets/onb_widgets.dart';

class SignInScreen extends GetView<SignInController> {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // The hero is always the brand colour, in light and dark mode.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: RiderColors.primary,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            Expanded(child: _hero(context)),
            Obx(() {
              if (controller.loadFailed.value) return _loadFailedCard(context);
              return controller.codeSent.value == null
                  ? _phoneCard(context)
                  : _codeCard(context);
            }),
          ],
        ),
      ),
    );
  }

  Widget _hero(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final onPrimary = RiderColors.onPrimary;
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        PositionedDirectional(
          end: -80,
          top: top - 50,
          child: ExcludeSemantics(
            child: Obx(() => Text(
                  controller.brandInitial,
                  style: rText(
                    size: 300,
                    weight: FontWeight.w800,
                    height: 1,
                    color: onPrimary.withValues(alpha: 0.08),
                  ),
                )),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(28, top + 32, 28, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BrandLogo(
                height: 44,
                onDark: true,
                alignment: AlignmentDirectional.centerStart,
                fallback: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                      color: onPrimary,
                      borderRadius: BorderRadius.circular(17)),
                  child: Center(
                      child: PhosphorIcon(PhosphorIconsFill.moped,
                          size: 30, color: RiderColors.primary)),
                ),
              ),
              const Spacer(),
              Obx(() => Text(
                    context.l10n.brandSignInHeadline,
                    style: rText(
                      size: 29,
                      weight: FontWeight.w800,
                      height: 1.15,
                      letterSpacing: -0.025 * 29,
                      color: onPrimary,
                    ),
                  )),
              const SizedBox(height: 10),
              Text(
                context.l10n.signIn2Subtitle,
                style: rText(
                  size: 14.5,
                  height: 1.5,
                  weight: FontWeight.w500,
                  color: onPrimary.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: 26),
            ],
          ),
        ),
      ],
    );
  }

  Widget _card({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 26, 24, 30),
      decoration: BoxDecoration(
        color: RiderColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
          top: false,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children)),
    );
  }

  Widget _error(BuildContext context) {
    return Obx(() {
      final key = controller.error.value;
      if (key == null) return const SizedBox(height: 12);
      return Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 2),
        child: Text(
          context.l10n.authError(key),
          style: rText(
              size: 12.5, weight: FontWeight.w600, color: RiderColors.danger),
        ),
      );
    });
  }

  Widget _phoneCard(BuildContext context) {
    final l10n = context.l10n;
    return _card(children: [
      Text(l10n.signInPhoneTitle,
          style: rText(size: 18, weight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(l10n.signInPhoneSubtitle,
          style: rText(
              size: 13, weight: FontWeight.w500, color: RiderColors.muted)),
      const SizedBox(height: 18),
      Directionality(
        textDirection: TextDirection.ltr,
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 6, 4),
          decoration: BoxDecoration(
              border: Border.all(color: RiderColors.border),
              borderRadius: BorderRadius.circular(14)),
          child: Row(
            children: [
              Obx(() {
                final dial = controller.dialCode;
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                      color: RiderColors.field,
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      if (dial != null)
                        CircleFlag(controller.countryCode, size: 18)
                      else
                        PhosphorIcon(PhosphorIconsRegular.globe,
                            size: 18, color: RiderColors.muted),
                      const SizedBox(width: 6),
                      Text(dial ?? '+',
                          style: rText(size: 14, weight: FontWeight.w700)),
                    ],
                  ),
                );
              }),
              const SizedBox(width: 10),
              Expanded(
                child: Obx(() => TextField(
                      controller: controller.phone,
                      keyboardType: TextInputType.phone,
                      onTapOutside: (_) =>
                          FocusManager.instance.primaryFocus?.unfocus(),
                      textDirection: TextDirection.ltr,
                      maxLength: 18,
                      autofillHints: [
                        controller.dialCode == null
                            ? AutofillHints.telephoneNumber
                            : AutofillHints.telephoneNumberNational
                      ],
                      inputFormatters: const [
                        DigitsFormatter(allowSpaces: true)
                      ],
                      style: rText(size: 15, weight: FontWeight.w600),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                        hintText: controller.dialCode == null
                            ? l10n.signIn2PhoneHintIntl
                            : l10n.signInPhoneHint,
                        hintStyle: rText(
                            size: 15,
                            weight: FontWeight.w500,
                            color: RiderColors.muted),
                      ),
                      onSubmitted: (_) => controller.sendCode(),
                    )),
              ),
            ],
          ),
        ),
      ),
      _error(context),
      Obx(() => RiderPrimaryBtn(
            label: l10n.signInSendCode,
            icon: context.forwardArrow,
            loading: controller.sending.value,
            onPressed: controller.sendCode,
          )),
      const SizedBox(height: 16),
      _terms(context),
    ]);
  }

  /// "By continuing you agree to the Rider Terms and Privacy Policy", with
  /// both names opening the pages.
  Widget _terms(BuildContext context) {
    final l10n = context.l10n;
    const termsMark = '\u0001';
    const privacyMark = '\u0002';
    final template = l10n.signIn2Terms(termsMark, privacyMark);
    final base = rText(
        size: 11.5,
        weight: FontWeight.w500,
        color: RiderColors.muted,
        height: 1.5);
    final link = base.copyWith(
        color: RiderColors.primaryStrong,
        fontWeight: FontWeight.w700,
        decoration: TextDecoration.underline,
        decorationColor: RiderColors.primaryStrong);
    final spans = <InlineSpan>[];
    final buffer = StringBuffer();
    void flush() {
      if (buffer.isNotEmpty) {
        spans.add(TextSpan(text: buffer.toString()));
        buffer.clear();
      }
    }

    for (final char in template.characters) {
      if (char == termsMark || char == privacyMark) {
        flush();
        final terms = char == termsMark;
        spans.add(TextSpan(
          text: terms ? l10n.signIn2TermsLink : l10n.signIn2PrivacyLink,
          style: link,
          recognizer: TapGestureRecognizer()
            ..onTap = () =>
                LegalLinks.open(terms ? LegalLinks.terms : LegalLinks.privacy),
        ));
      } else {
        buffer.write(char);
      }
    }
    flush();
    return Text.rich(TextSpan(style: base, children: spans),
        textAlign: TextAlign.center);
  }

  Widget _codeCard(BuildContext context) {
    final l10n = context.l10n;
    return _card(children: [
      Text(l10n.signInCodeTitle,
          style: rText(size: 18, weight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(
        l10n.signInCodeSubtitle(
            ltr(controller.codeSent.value?.phoneE164 ?? '')),
        style:
            rText(size: 13, weight: FontWeight.w500, color: RiderColors.muted),
      ),
      const SizedBox(height: 18),
      TextField(
        controller: controller.code,
        onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
        keyboardType: TextInputType.number,
        autofillHints: const [AutofillHints.oneTimeCode],
        maxLength: 6,
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
        inputFormatters: const [DigitsFormatter()],
        style: rMono(size: 24, weight: FontWeight.w700),
        decoration: InputDecoration(
          counterText: '',
          hintText: '••••••',
          hintStyle: rMono(size: 24, color: RiderColors.muted),
          filled: true,
          fillColor: RiderColors.field,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none),
        ),
        onChanged: (value) {
          if (value.length == 6) controller.verify();
        },
      ),
      _error(context),
      Obx(() => RiderPrimaryBtn(
            label: l10n.signInVerify,
            icon: PhosphorIconsBold.check,
            loading: controller.verifying.value,
            onPressed: controller.verify,
          )),
      const SizedBox(height: 10),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: TextButton(
                onPressed: controller.changeNumber,
                child: Text(l10n.signInChangeNumber,
                    style: rText(
                        size: 13,
                        weight: FontWeight.w700,
                        color: RiderColors.primaryStrong))),
          ),
          Flexible(
            child: Obx(() {
              final wait = controller.resendIn.value;
              final enabled = wait == 0 &&
                  !controller.sending.value &&
                  !controller.verifying.value;
              return TextButton(
                onPressed:
                    enabled ? () => controller.sendCode(resend: true) : null,
                child: Text(
                    wait > 0 ? l10n.signIn2ResendIn(wait) : l10n.signInResend,
                    style: rText(
                        size: 13,
                        weight: FontWeight.w700,
                        color: enabled
                            ? RiderColors.primaryStrong
                            : RiderColors.muted)),
              );
            }),
          ),
        ],
      ),
    ]);
  }

  Widget _loadFailedCard(BuildContext context) {
    final l10n = context.l10n;
    return _card(children: [
      Row(
        children: [
          PhosphorIcon(PhosphorIconsFill.checkCircle,
              size: 22, color: RiderColors.success),
          const SizedBox(width: 8),
          Expanded(
            child: Text(l10n.signIn2LoadFailedTitle,
                style: rText(size: 18, weight: FontWeight.w800)),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Text(l10n.signIn2LoadFailed,
          style: rText(
              size: 13,
              weight: FontWeight.w500,
              color: RiderColors.muted,
              height: 1.45)),
      const SizedBox(height: 18),
      Obx(() => RiderPrimaryBtn(
            label: l10n.actionRetry,
            icon: PhosphorIconsBold.arrowsClockwise,
            loading: controller.retrying.value,
            onPressed: controller.retryLoad,
          )),
      const SizedBox(height: 8),
      TextButton(
        onPressed: controller.startOver,
        child: Text(l10n.actionSignOut,
            style: rText(
                size: 13, weight: FontWeight.w700, color: RiderColors.muted)),
      ),
    ]);
  }
}
