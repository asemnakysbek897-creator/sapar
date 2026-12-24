import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Состояние настроек. Equatable сравнивает состояния по значениям,
/// поэтому экран не перерисовывается, если ничего не изменилось.
class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final bool onboardingSeen;
  final Locale locale;

  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.onboardingSeen = false,
    this.locale = const Locale('ru'),
  });

  SettingsState copyWith({ThemeMode? themeMode, bool? onboardingSeen, Locale? locale}) => SettingsState(
        themeMode: themeMode ?? this.themeMode,
        onboardingSeen: onboardingSeen ?? this.onboardingSeen,
        locale: locale ?? this.locale,
      );

  @override
  List<Object> get props => [themeMode, onboardingSeen, locale];
}
