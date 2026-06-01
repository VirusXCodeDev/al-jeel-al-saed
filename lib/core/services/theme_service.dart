import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _themeKey = 'theme_mode';
  static const String _dark = 'dark';
  static const String _light = 'light';

  Future<bool> isDarkMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return (prefs.getString(_themeKey) ?? _light) == _dark;
    } catch (e) {
      return false;
    }
  }

  Future<void> setThemeMode(bool isDark) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, isDark ? _dark : _light);
    } catch (e) {
      debugPrint('Error saving theme: $e');
    }
  }

  Future<void> clearThemePreference() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_themeKey);
    } catch (e) {
      debugPrint('Error clearing theme: $e');
    }
  }
}
