/// Адреса экранов для навигации (go_router).
class AppRoutes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const places = '/places';
  static const trips = '/trips';
  static const favorites = '/favorites';
  static const profile = '/profile';
}

/// Как приложение представляется сайтам (Википедия просит указывать).
const kUserAgent = 'SaparApp/1.0 (UIB student project, Flutter)';

/// Ключи, под которыми настройки лежат в SharedPreferences.
class PrefKeys {
  static const language = 'language';
  static const themeMode = 'theme_mode';
  static const onboardingSeen = 'onboarding_seen';
}
