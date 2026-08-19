import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  static const _tokenKey        = 'auth_token';
  static const _userDataKey     = 'user_data';
  static const _roleKey         = 'user_role';
  static const _merchantTypeKey = 'merchant_type';
  static const _merchantIdKey   = 'merchant_id';
  static const _webEmailKey     = 'web_email';
  static const _webPasswordKey  = 'web_password';

  // ── Token ──────────────────────────────────────────────────────────────────
  static Future<void> saveToken(String token) =>
      _storage.write(key: _tokenKey, value: token);

  static Future<String?> getToken() => _storage.read(key: _tokenKey);

  static Future<bool> hasToken() async {
    final t = await _storage.read(key: _tokenKey);
    return t != null && t.isNotEmpty;
  }

  // ── User data ──────────────────────────────────────────────────────────────
  static Future<void> saveUserData(Map<String, dynamic> data) =>
      _storage.write(key: _userDataKey, value: jsonEncode(data));

  static Future<Map<String, dynamic>?> getUserData() async {
    final raw = await _storage.read(key: _userDataKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  // ── Role ───────────────────────────────────────────────────────────────────
  static Future<void> saveRole(String role) =>
      _storage.write(key: _roleKey, value: role);

  static Future<String?> getRole() => _storage.read(key: _roleKey);

  // ── Merchant Type ──────────────────────────────────────────────────────────
  static Future<void> saveMerchantType(String? type) async {
    if (type != null) {
      await _storage.write(key: _merchantTypeKey, value: type);
    }
  }

  static Future<String?> getMerchantType() =>
      _storage.read(key: _merchantTypeKey);

  // ── Merchant Id ────────────────────────────────────────────────────────────
  static Future<void> saveMerchantId(String? id) async {
    if (id != null) {
      await _storage.write(key: _merchantIdKey, value: id);
    }
  }

  static Future<String?> getMerchantId() =>
      _storage.read(key: _merchantIdKey);

  // ── Web credentials (used for Mental Math WebView auto-login) ─────────────
  static Future<void> saveWebCredentials(String email, String password) async {
    await _storage.write(key: _webEmailKey, value: email);
    await _storage.write(key: _webPasswordKey, value: password);
  }

  static Future<({String email, String password})?> getWebCredentials() async {
    final email    = await _storage.read(key: _webEmailKey);
    final password = await _storage.read(key: _webPasswordKey);
    if (email == null || password == null) return null;
    return (email: email, password: password);
  }

  // ── Biometric credentials ──────────────────────────────────────────────────
  static Future<void> saveBiometricPassword(String email, String password) =>
      _storage.write(key: 'biometric_pass_$email', value: password);

  static Future<String?> getBiometricPassword(String email) =>
      _storage.read(key: 'biometric_pass_$email');

  static Future<void> deleteBiometricPassword(String email) =>
      _storage.delete(key: 'biometric_pass_$email');

  // ── Pending biometric setup (cleared after home screen processes it) ────────
  static Future<void> savePendingBiometricPassword(String password) =>
      _storage.write(key: '_pending_bio_setup', value: password);

  static Future<String?> getPendingBiometricPassword() =>
      _storage.read(key: '_pending_bio_setup');

  static Future<void> clearPendingBiometricPassword() =>
      _storage.delete(key: '_pending_bio_setup');

  // ── Clear ──────────────────────────────────────────────────────────────────

  /// Clears only the session (token, user data, role, merchant info).
  /// Biometric passwords (biometric_pass_*) are kept so the user can
  /// log back in with Face ID / fingerprint after logout.
  static Future<void> clearSession() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _userDataKey);
    await _storage.delete(key: _roleKey);
    await _storage.delete(key: _merchantTypeKey);
    await _storage.delete(key: _merchantIdKey);
  }

  /// Full wipe — use only when the user explicitly removes their account
  /// or disables biometric. Deletes everything including biometric passwords.
  static Future<void> clearAll() => _storage.deleteAll();
}
