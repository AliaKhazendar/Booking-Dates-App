import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:shared_preferences/shared_preferences.dart';


enum LoginResult { success, noAccount, invalidCredentials }

class LocalUserProfile {
  const LocalUserProfile({required this.name, required this.email});

  final String name;
  final String email;
}

/// Device-local authentication for this offline classroom demo.
///
/// This is not a replacement for server-side authentication. Passwords are
/// stored as salted PBKDF2 verifiers so they are never persisted as plain text.
class LocalAuthService {
  LocalAuthService._();

  static final instance = LocalAuthService._();

  static const _nameKey = 'user_name';
  static const _emailKey = 'user_email';
  static const _legacyPasswordKey = 'user_password';
  static const _passwordHashKey = 'user_password_hash';
  static const _passwordSaltKey = 'user_password_salt';
  static const _loggedInKey = 'is_logged_in';

  static final _passwordAlgorithm = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 100000,
    bits: 256,
  );

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    await prefs.setString(_emailKey, email);
    await _storePassword(prefs, password);
    await prefs.setBool(_loggedInKey, true);
  }

  Future<LoginResult> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_emailKey);

    if (savedEmail == null) return LoginResult.noAccount;
    if (savedEmail != email) return LoginResult.invalidCredentials;

    final isValid = await _verifyPassword(prefs, password);
    if (!isValid) return LoginResult.invalidCredentials;

    await prefs.setBool(_loggedInKey, true);
    return LoginResult.success;
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loggedInKey) ?? false;
  }

  Future<LocalUserProfile> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalUserProfile(
      name: prefs.getString(_nameKey) ?? '',
      email: prefs.getString(_emailKey) ?? '',
    );
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
  }

  Future<bool> _verifyPassword(SharedPreferences prefs, String password) async {
    final encodedHash = prefs.getString(_passwordHashKey);
    final encodedSalt = prefs.getString(_passwordSaltKey);

    if (encodedHash != null && encodedSalt != null) {
      final expected = base64Url.decode(encodedHash);
      final actual = await _derivePassword(
        password,
        base64Url.decode(encodedSalt),
      );
      return _constantTimeEquals(actual, expected);
    }

    // Upgrade accounts created by older versions after one successful login.
    final legacyPassword = prefs.getString(_legacyPasswordKey);
    if (legacyPassword != password) return false;

    await _storePassword(prefs, password);
    return true;
  }

  Future<void> _storePassword(SharedPreferences prefs, String password) async {
    final random = Random.secure();
    final salt = List<int>.generate(16, (_) => random.nextInt(256));
    final hash = await _derivePassword(password, salt);

    await prefs.setString(_passwordSaltKey, base64Url.encode(salt));
    await prefs.setString(_passwordHashKey, base64Url.encode(hash));
    await prefs.remove(_legacyPasswordKey);
  }

  Future<List<int>> _derivePassword(String password, List<int> salt) async {
    final key = await _passwordAlgorithm.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );
    return key.extractBytes();
  }

  bool _constantTimeEquals(List<int> first, List<int> second) {
    if (first.length != second.length) return false;

    var difference = 0;
    for (var index = 0; index < first.length; index++) {
      difference |= first[index] ^ second[index];
    }
    return difference == 0;
  }
}
