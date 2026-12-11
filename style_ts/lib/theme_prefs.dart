import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Saves the Light/Dark choice in encrypted storage.
/// On Android, flutter_secure_storage keeps its encryption key in the
/// Android Keystore, so the value is stored encrypted.
class ThemePrefs {
  static const _key = 'app_theme_mode';
  static const _storage = FlutterSecureStorage();

  /// Reads the saved mode. Default is dark (the original StyleTS look).
  static Future<ThemeMode> loadThemeMode() async {
    try {
      final v = await _storage.read(key: _key);
      return v == 'light' ? ThemeMode.light : ThemeMode.dark;
    } catch (_) {
      return ThemeMode.dark;
    }
  }

  /// Saves 'dark' or 'light'.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
    } catch (_) {}
  }
}