import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  SharedPrefService._();

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get prefs => _prefs;

  static const String isLoggedInKey = "isLoggedIn";

  static const String firstNameKey = "firstName";

  static const String lastNameKey = "lastName";

  static const String emailKey = "email";

  static const String themeKey = "themeMode";
}
