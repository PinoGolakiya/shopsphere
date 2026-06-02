import 'package:flutter/material.dart';
import '../../core/services/shared_pref_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  bool _isLoggedIn = false;

  ThemeMode get themeMode => _themeMode;

  bool get isLoggedIn => _isLoggedIn;

  ThemeProvider() {
    _load();
  }

  void _load() {
    final theme = SharedPrefService.prefs.getString('theme_mode');
    final login = SharedPrefService.prefs.getBool('is_logged_in') ?? false;

    _isLoggedIn = login;

    switch (theme) {
      case 'light':
        _themeMode = ThemeMode.light;
        break;
      case 'dark':
        _themeMode = ThemeMode.dark;
        break;
      default:
        _themeMode = ThemeMode.system;
    }
  }

  void updateTheme(ThemeMode mode) {
    _themeMode = mode;
    SharedPrefService.prefs.setString('theme_mode', mode.name);
    notifyListeners();
  }

  Future<void> setLogin(bool value) async {
    _isLoggedIn = value;
    await SharedPrefService.prefs.setBool('is_logged_in', value);
    notifyListeners();
  }

  Future<void> logoutFlag() async {
    _isLoggedIn = false;
    await SharedPrefService.prefs.setBool('is_logged_in', false);
    notifyListeners();
  }
}
