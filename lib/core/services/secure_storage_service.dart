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

  // ── Clear ──────────────────────────────────────────────────────────────────
  static Future<void> clearAll() => _storage.deleteAll();
}
