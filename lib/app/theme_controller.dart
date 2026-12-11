
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  ThemeController._();

  static final ThemeController instance = ThemeController._();

  static const String _themeKey = 'isDarkMode';

  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  Future<void> loadTheme() async {
    final preferences = await SharedPreferences.getInstance();

    final isDark = preferences.getBool(_themeKey) ?? true;

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode = isDarkMode
        ? ThemeMode.light
        : ThemeMode.dark;

    final preferences = await SharedPreferences.getInstance();

    await preferences.setBool(
      _themeKey,
      isDarkMode,
    );

    notifyListeners();
  }

  Future<void> setTheme(ThemeMode mode) async {
    _themeMode = mode == ThemeMode.dark
        ? ThemeMode.dark
        : ThemeMode.light;

    final preferences = await SharedPreferences.getInstance();

    await preferences.setBool(
      _themeKey,
      isDarkMode,
    );

    notifyListeners();
  }
}
