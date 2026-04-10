import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppThemeMode {
  system,
  light,
  dark;

  String toPrefsValue() {
    switch (this) {
      case AppThemeMode.system:
        return 'system';
      case AppThemeMode.light:
        return 'light';
      case AppThemeMode.dark:
        return 'dark';
    }
  }

  ThemeMode toThemeMode() {
    switch (this) {
      case AppThemeMode.system:
        return ThemeMode.system;
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
    }
  }

  static AppThemeMode fromPrefsValue(String? value) {
    switch (value) {
      case 'light':
        return AppThemeMode.light;
      case 'dark':
        return AppThemeMode.dark;
      default:
        return AppThemeMode.system;
    }
  }
}

class ThemePrefs {
  ThemePrefs._();

  static const _kAppThemeMode = 'app_theme_mode';

  static Future<AppThemeMode> loadThemeMode() async {
    final p = await SharedPreferences.getInstance();
    return AppThemeMode.fromPrefsValue(p.getString(_kAppThemeMode));
  }

  static Future<void> saveThemeMode(AppThemeMode mode) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_kAppThemeMode, mode.toPrefsValue());
  }
}
