import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';

/// Phone-number sign-in through Firebase. Riders sign in by phone only: the
/// number is how stores and customers reach them.
class FirebasePhoneAuth {
  FirebasePhoneAuth({FirebaseAuth? auth})
      : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  /// Sends the SMS code. Completes with a verification id, or with null when
  /// Android verified the number automatically (no code needed).
  ///
  /// [onLateVerified] fires when Android reads the SMS by itself AFTER the
  /// code screen is showing (the future has completed by then): Firebase is
  /// signed in and the app login still has to be finished.
  Future<RiderCodeSent?> sendCode(String phoneE164,
      {int? resendToken,
      void Function()? onLateVerified,
      void Function(Object error)? onLateError}) {
    final completer = Completer<RiderCodeSent?>();

    _auth.verifyPhoneNumber(
      phoneNumber: phoneE164,
      forceResendingToken: resendToken,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (credential) async {
        try {
          await _auth.signInWithCredential(credential);
          if (!completer.isCompleted) {
            completer.complete(null);
          } else {
            onLateVerified?.call();
          }
        } catch (error) {
          if (!completer.isCompleted) {
            completer.completeError(error);
          } else {
            onLateError?.call(error);
          }
        }
      },
      verificationFailed: (error) {
        if (!completer.isCompleted) completer.completeError(error);
      },
      codeSent: (verificationId, token) {
        if (!completer.isCompleted) {
          completer.complete(RiderCodeSent(
              verificationId: verificationId,
              resendToken: token,
              phoneE164: phoneE164));
        }
      },
      codeAutoRetrievalTimeout: (_) {},
    );

    return completer.future;
  }

  Future<void> confirmCode(String verificationId, String smsCode) async {
    final credential = PhoneAuthProvider.credential(
        verificationId: verificationId, smsCode: smsCode);
    await _auth.signInWithCredential(credential);
  }

  Future<String> idToken() async {
    final token = await _auth.currentUser?.getIdToken(true);
    if (token == null || token.isEmpty) {
      // No message: the screen shows its own localised generic error.
      throw FirebaseAuthException(code: 'invalid-user-token');
    }
    return token;
  }

  Future<void> signOut() => _auth.signOut();

  /// Re-proves the number before deleting the account. Returns the code
  /// session, or null when Android verified it by itself (done already).
  Future<RiderCodeSent?> startReauthentication() {
    final user = _auth.currentUser;
    final phone = user?.phoneNumber;
    if (user == null || phone == null || phone.isEmpty) {
      throw FirebaseAuthException(code: 'requires-recent-login');
    }
    final completer = Completer<RiderCodeSent?>();
    _auth.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (credential) async {
        try {
          await user.reauthenticateWithCredential(credential);
          if (!completer.isCompleted) completer.complete(null);
        } catch (error) {
          if (!completer.isCompleted) completer.completeError(error);
        }
      },
      verificationFailed: (error) {
        if (!completer.isCompleted) completer.completeError(error);
      },
      codeSent: (verificationId, token) {
        if (!completer.isCompleted) {
          completer.complete(RiderCodeSent(
              verificationId: verificationId,
              resendToken: token,
              phoneE164: phone));
        }
      },
      codeAutoRetrievalTimeout: (_) {},
    );
    return completer.future;
  }

  Future<void> confirmReauthentication(
      String verificationId, String smsCode) async {
    final user = _auth.currentUser;
    if (user == null) throw FirebaseAuthException(code: 'invalid-user-token');
    await user.reauthenticateWithCredential(PhoneAuthProvider.credential(
        verificationId: verificationId, smsCode: smsCode));
  }
}

class RiderCodeSent {
  const RiderCodeSent(
      {required this.verificationId,
      required this.phoneE164,
      this.resendToken});

  final String verificationId;
  final String phoneE164;
  final int? resendToken;
}
