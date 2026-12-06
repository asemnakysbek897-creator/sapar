import 'package:equatable/equatable.dart';

import '../../models/app_user.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

/// Состояние авторизации: кто вошёл, идёт ли запрос и есть ли ошибка.
class AuthState extends Equatable {
  final AuthStatus status;
  final AppUser? user;
  final bool isLoading;
  final String? error;
  final String? info;

  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.isLoading = false,
    this.error,
    this.info,
  });

  bool get isAuthenticated => status == AuthStatus.authenticated;

  AuthState copyWith({
    AuthStatus? status,
    AppUser? user,
    bool? isLoading,
    String? error,
    String? info,
  }) =>
      AuthState(
        status: status ?? this.status,
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        error: error, // ошибка и подсказка не переносятся в следующее состояние
        info: info,
      );

  @override
  List<Object?> get props => [status, user, isLoading, error, info];
}
