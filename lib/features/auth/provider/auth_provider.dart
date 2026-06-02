import 'package:flutter/material.dart';

import '../../../core/services/shared_pref_service.dart';

class AuthProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  bool get isLoading => _isLoading;

  bool get obscurePassword => _obscurePassword;

  bool get isLoggedIn =>
      SharedPrefService.prefs.getBool(SharedPrefService.isLoggedInKey) ?? false;

  String get firstName =>
      SharedPrefService.prefs.getString(SharedPrefService.firstNameKey) ?? '';

  String get lastName =>
      SharedPrefService.prefs.getString(SharedPrefService.lastNameKey) ?? '';

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  Future<bool> login() async {
    if (!formKey.currentState!.validate()) {
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      await SharedPrefService.prefs.setBool(
        SharedPrefService.isLoggedInKey,
        true,
      );

      await SharedPrefService.prefs.setString(
        SharedPrefService.firstNameKey,
        firstNameController.text.trim(),
      );

      await SharedPrefService.prefs.setString(
        SharedPrefService.lastNameKey,
        lastNameController.text.trim(),
      );

      await SharedPrefService.prefs.setString(
        SharedPrefService.emailKey,
        emailController.text.trim(),
      );

      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  Future<void> logout() async {
    await SharedPrefService.prefs.clear();

    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    passwordController.clear();

    notifyListeners();
  }
  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
