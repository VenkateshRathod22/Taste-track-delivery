import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_user.dart';

class SessionStore {
  SessionStore(this._prefs);

  final SharedPreferences _prefs;

  static const _tokenKey = 'access_token';
  static const _userKey = 'auth_user';
  static const _languageKey = 'language_code';
  static const _bootstrapKey = 'app_bootstrap';
  static const _themeKey = 'theme_mode';

  String? get accessToken => _prefs.getString(_tokenKey);

  AuthUser? get user {
    final raw = _prefs.getString(_userKey);
    if (raw == null) return null;
    try {
      return AuthUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  bool get isSignedIn => accessToken != null && user != null;

  Future<void> saveSession(
      {required String token, required AuthUser user}) async {
    await _prefs.setString(_tokenKey, token);
    await saveUser(user);
  }

  Future<void> saveUser(AuthUser user) =>
      _prefs.setString(_userKey, jsonEncode(user.toJson()));

  Future<void> clearSession() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_userKey);
  }

  /// Null until the rider picks a language, so the first launch follows the
  /// device locale.
  String? get languageCode => _prefs.getString(_languageKey);

  Future<void> setLanguageCode(String code) =>
      _prefs.setString(_languageKey, code);

  /// `system` / `light` / `dark`; null until the rider picks one. A device
  /// preference, so signing out keeps it.
  String? get themeMode => _prefs.getString(_themeKey);

  Future<void> setThemeMode(String value) => _prefs.setString(_themeKey, value);

  Map<String, dynamic>? get bootstrapJson {
    final raw = _prefs.getString(_bootstrapKey);
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveBootstrap(Map<String, dynamic> json) =>
      _prefs.setString(_bootstrapKey, jsonEncode(json));
}
