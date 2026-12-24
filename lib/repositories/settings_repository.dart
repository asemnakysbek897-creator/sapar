import 'package:flutter/material.dart';

import '../services/preferences_service.dart';

/// Репозиторий настроек: переводит «сырые» строки из памяти
/// в понятные приложению типы (например, ThemeMode).
class SettingsRepository {
  final PreferencesService _prefs;

  SettingsRepository(this._prefs);

  ThemeMode loadThemeMode() => switch (_prefs.themeMode) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  Future<void> saveThemeMode(ThemeMode mode) => _prefs.setThemeMode(mode.name);

  /// Язык приложения: kk, ru или en. По умолчанию — русский.
  Locale loadLocale() => Locale(_prefs.language ?? 'ru');

  Future<void> saveLocale(Locale locale) => _prefs.setLanguage(locale.languageCode);

  bool get onboardingSeen => _prefs.onboardingSeen;

  Future<void> completeOnboarding() => _prefs.setOnboardingSeen();
}
