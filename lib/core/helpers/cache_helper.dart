// ملف: cache_helper.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences _prefs;

  // Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String isLoggedInKey = 'is_logged_in';
  static const String fcmTokenKey = 'fcm_token';

  static const String hasSeenOnboardingKey = 'hasSeenOnboarding';
  static const String appLanguageKey = 'app_language';
  static const String appThemeKey = 'app_theme';
  static const String notificationEnabledKey = 'notification_enabled';
  static const String hasSeenNotificationPermissionKey = 'has_seen_notification_permission';
  static const String hasSeenPermissionsScreenKey = 'has_seen_permissions_screen';
  static const String biometricEnabledKey = 'biometric_enabled';
  static const String biometricAskedKey = 'biometric_asked';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _prefs.setString(accessTokenKey, accessToken);
    await _prefs.setString(refreshTokenKey, refreshToken);
    await _prefs.setBool(isLoggedInKey, true);
  }

  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _prefs.setString(userDataKey, jsonEncode(userData));
  }

  static String? getAccessToken() {
    return _prefs.getString(accessTokenKey);
  }

  static String? getRefreshToken() {
    return _prefs.getString(refreshTokenKey);
  }

  static bool isLoggedIn() {
    return _prefs.getBool(isLoggedInKey) ?? false;
  }

  static Map<String, dynamic>? getUserData() {
    final userDataString = _prefs.getString(userDataKey);
    if (userDataString != null) {
      return jsonDecode(userDataString);
    }
    return null;
  }

  static Future<void> clearUserData() async {
    await _prefs.remove(accessTokenKey);
    await _prefs.remove(refreshTokenKey);
    await _prefs.remove(userDataKey);
    await _prefs.setBool(isLoggedInKey, false);
  }

  static Future<void> clearAllData() async {
    await _prefs.remove(accessTokenKey);
    await _prefs.remove(refreshTokenKey);
    await _prefs.remove(userDataKey);
    await _prefs.remove(isLoggedInKey);
    await _prefs.remove(fcmTokenKey);
    // keeps: hasSeenOnboardingKey, appLanguageKey, appThemeKey,
    //        notificationEnabledKey, hasSeenNotificationPermissionKey
  }

  static Future<void> setHasSeenOnboarding(bool value) async {
    await _prefs.setBool(hasSeenOnboardingKey, value);
  }

  static bool hasSeenOnboarding() {
    return _prefs.getBool(hasSeenOnboardingKey) ?? false;
  }

  static Future<void> setAppLanguage(String language) async {
    await _prefs.setString(appLanguageKey, language);
  }

  static String? getAppLanguage() {
    return _prefs.getString(appLanguageKey);
  }

  static Future<void> saveFcmToken(String token) async {
    await _prefs.setString(fcmTokenKey, token);
  }

  static String? getFcmToken() {
    return _prefs.getString(fcmTokenKey);
  }

  static Future<void> clearFcmToken() async {
    await _prefs.remove(fcmTokenKey);
  }

  static Future<void> setHasSeenNotificationPermission(bool value) async {
    await _prefs.setBool(hasSeenNotificationPermissionKey, value);
  }

  static bool hasSeenNotificationPermission() {
    return _prefs.getBool(hasSeenNotificationPermissionKey) ?? false;
  }

  static Future<void> setHasSeenPermissionsScreen(bool value) async {
    await _prefs.setBool(hasSeenPermissionsScreenKey, value);
  }

  static bool hasSeenPermissionsScreen() {
    return _prefs.getBool(hasSeenPermissionsScreenKey) ?? false;
  }

  // Biometric
  static Future<void> setBiometricEnabled(bool value) async {
    await _prefs.setBool(biometricEnabledKey, value);
  }

  static bool isBiometricEnabled() {
    return _prefs.getBool(biometricEnabledKey) ?? false;
  }

  static Future<void> setBiometricAsked(bool value) async {
    await _prefs.setBool(biometricAskedKey, value);
  }

  static bool wasBiometricAsked() {
    return _prefs.getBool(biometricAskedKey) ?? false;
  }

  // Basic Getters
  static String? getString({required String key}) {
    return _prefs.getString(key);
  }

  static int? getInt({required String key}) {
    return _prefs.getInt(key);
  }

  static double? getDouble({required String key}) {
    return _prefs.getDouble(key);
  }

  static bool? getBool({required String key}) {
    return _prefs.getBool(key);
  }

  static List<String>? getStringList({required String key}) {
    return _prefs.getStringList(key);
  }
}
