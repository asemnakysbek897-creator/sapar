import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/settings_repository.dart';
import 'settings_state.dart';

/// Логика настроек: загрузить при запуске, сменить тему, отметить онбординг.
/// Экран только вызывает методы, а решает и сохраняет всё Cubit.
class SettingsCubit extends Cubit<SettingsState> {
  final SettingsRepository _repository;

  SettingsCubit(this._repository) : super(const SettingsState());

  /// Восстанавливаем сохранённые настройки после запуска.
  void load() => emit(SettingsState(
        themeMode: _repository.loadThemeMode(),
        onboardingSeen: _repository.onboardingSeen,
        locale: _repository.loadLocale(),
      ));

  /// Сменить язык: интерфейс перерисуется сразу, выбор сохранится в телефоне.
  Future<void> setLocale(Locale locale) async {
    emit(state.copyWith(locale: locale));
    await _repository.saveLocale(locale);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    await _repository.saveThemeMode(mode);
  }

  Future<void> completeOnboarding() async {
    emit(state.copyWith(onboardingSeen: true));
    await _repository.completeOnboarding();
  }
}
