import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Состояние настроек. Equatable сравнивает состояния по значениям,
/// поэтому экран не перерисовывается, если ничего не изменилось.
class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final bool onboardingSeen;

  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.onboardingSeen = false,
  });

  SettingsState copyWith({ThemeMode? themeMode, bool? onboardingSeen}) => SettingsState(
        themeMode: themeMode ?? this.themeMode,
        onboardingSeen: onboardingSeen ?? this.onboardingSeen,
      );

  @override
  List<Object> get props => [themeMode, onboardingSeen];
}
