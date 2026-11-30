import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/auth/firebase_phone_auth.dart';
import '../../../core/config/app_bootstrap.dart';
import '../../../core/config/app_config_controller.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/state/rider_state.dart';
import '../onboarding_flow.dart';
import '../widgets/onb_widgets.dart';

class SignInController extends GetxController {
  final phone = TextEditingController();
  final code = TextEditingController();
  final sending = false.obs;
  final verifying = false.obs;
  final error = RxnString();
  final codeSent = Rxn<RiderCodeSent>();

  /// Seconds until another code may be requested.
  final resendIn = 0.obs;

  /// Signed in, but the rider account couldn't be loaded afterwards.
  final loadFailed = false.obs;
  final retrying = false.obs;

  static const resendCooldown = 60;
  Timer? _cooldown;

  AuthRepository get _auth => Get.find<AuthRepository>();
  AppConfigController get _config => Get.find<AppConfigController>();
  MarketInfo get market => _config.market;

  /// The market's dialling code, e.g. `+92`, or null until the market is
  /// known — then the rider types the full international number.
  String? get dialCode => market.phonePrefix == null ? null : market.dialCode;

  String get countryCode => market.countryCode.toLowerCase();

  /// The operator's initial for the hero watermark.
  String get brandInitial => _config.branding.initial.toUpperCase();

  @override
  void onInit() {
    super.onInit();
    // No cached market yet (first launch offline): try again now.
    if (market.phonePrefix == null) _config.refresh();
  }

  String get _digits =>
      normalizeDigits(phone.text).replaceAll(RegExp(r'\D'), '');

  /// The national number, without the trunk `0` some people type first or
  /// the country code typed again (+92 300… / 92300…).
  String get _national {
    var digits = _digits;
    final dial = (dialCode ?? '').replaceAll(RegExp(r'\D'), '');
    final expected = market.phoneDigits;
    final international =
        phone.text.trimLeft().startsWith('+') || digits.startsWith('00');
    if (dial.isNotEmpty) {
      digits = digits.replaceFirst(RegExp(r'^00'), '');
      if ((international ||
              (expected != null && digits.length == expected + dial.length)) &&
          digits.startsWith(dial)) {
        digits = digits.substring(dial.length);
      }
    }
    return digits.replaceFirst(RegExp(r'^0+'), '');
  }

  String get _e164 {
    final dial = dialCode;
    return dial == null ? '+$_digits' : '$dial$_national';
  }

  /// An error message (or error key) when the number can't be right.
  String? _validatePhone() {
    if (dialCode == null) {
      final length = _digits.length;
      return length < 8 || length > 15 ? 'authErrorInvalidPhone' : null;
    }
    final national = _national;
    final expected = market.phoneDigits;
    if (expected != null && expected > 0) {
      return national.length == expected
          ? null
          : l10n.signIn2PhoneDigits(expected);
    }
    return national.length < 6 || national.length > 14
        ? 'authErrorInvalidPhone'
        : null;
  }

  Future<void> sendCode({bool resend = false}) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (sending.value || verifying.value) return;
    if (resend && resendIn.value > 0) return;
    final invalid = resend ? null : _validatePhone();
    if (invalid != null) {
      error.value = invalid;
      return;
    }
    error.value = null;
    sending.value = true;
    try {
      final previous = codeSent.value;
      final sent = await _auth.sendCode(
          resend ? (previous?.phoneE164 ?? _e164) : _e164,
          resendToken: resend ? previous?.resendToken : null,
          onLateSignIn: (_) => _onLateSignIn(),
          onLateError: _onLateError);
      if (sent == null) {
        // Android verified the number by itself; no code to type.
        await _auth.exchangeFirebaseToken();
        await _continue();
        return;
      }
      codeSent.value = sent;
      code.clear();
      _startCooldown();
      if (resend) RiderState.toast(l10n.signIn2CodeResent);
    } catch (e) {
      error.value = AuthRepository.errorKey(e);
    } finally {
      sending.value = false;
    }
  }

  Future<void> verify() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (verifying.value || sending.value) return;
    final sent = codeSent.value;
    if (sent == null) return;
    final value = normalizeDigits(code.text).trim();
    if (value.length < 6) {
      error.value = 'authErrorWrongCode';
      return;
    }
    error.value = null;
    verifying.value = true;
    try {
      await _auth.confirmCode(sent.verificationId, value);
      await _continue();
    } catch (e) {
      error.value = AuthRepository.errorKey(e);
    } finally {
      verifying.value = false;
    }
  }

  /// Android read the SMS by itself while the code screen was showing.
  Future<void> _onLateSignIn() async {
    if (isClosed || codeSent.value == null || verifying.value) return;
    verifying.value = true;
    try {
      await _continue();
    } finally {
      verifying.value = false;
    }
  }

  void _onLateError(Object failure) {
    if (isClosed || codeSent.value == null) return;
    error.value = AuthRepository.errorKey(failure);
  }

  void changeNumber() {
    if (verifying.value) return;
    codeSent.value = null;
    error.value = null;
    code.clear();
  }

  /// Retries loading the account after a successful sign-in.
  Future<void> retryLoad() async {
    if (retrying.value) return;
    retrying.value = true;
    try {
      await _continue();
    } finally {
      retrying.value = false;
    }
  }

  /// Drops the half-finished session and starts over on this screen.
  Future<void> startOver() async {
    if (retrying.value) return;
    retrying.value = true;
    try {
      await _auth.signOut();
      Get.find<RiderState>().reset();
    } finally {
      retrying.value = false;
      loadFailed.value = false;
      codeSent.value = null;
      error.value = null;
      code.clear();
    }
  }

  Future<void> _continue() async {
    try {
      final profile = await Get.find<RiderState>().loadProfile();
      loadFailed.value = false;
      OnboardingFlow.resume(profile);
    } catch (e) {
      loadFailed.value = true;
    }
  }

  void _startCooldown() {
    _cooldown?.cancel();
    resendIn.value = resendCooldown;
    _cooldown = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendIn.value <= 1) {
        resendIn.value = 0;
        timer.cancel();
      } else {
        resendIn.value--;
      }
    });
  }

  @override
  void onClose() {
    _cooldown?.cancel();
    phone.dispose();
    code.dispose();
    super.onClose();
  }
}
