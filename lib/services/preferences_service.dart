import 'package:shared_preferences/shared_preferences.dart';

import '../utils/constants.dart';

/// Сервис — единственное место, которое знает про SharedPreferences.
/// Остальной код не работает с памятью телефона напрямую.
class PreferencesService {
  final SharedPreferences _prefs;

  PreferencesService(this._prefs);

  String? get themeMode => _prefs.getString(PrefKeys.themeMode);
  Future<void> setThemeMode(String value) => _prefs.setString(PrefKeys.themeMode, value);

  String? get language => _prefs.getString(PrefKeys.language);
  Future<void> setLanguage(String code) => _prefs.setString(PrefKeys.language, code);

  bool get onboardingSeen => _prefs.getBool(PrefKeys.onboardingSeen) ?? false;
  Future<void> setOnboardingSeen() => _prefs.setBool(PrefKeys.onboardingSeen, true);
}
