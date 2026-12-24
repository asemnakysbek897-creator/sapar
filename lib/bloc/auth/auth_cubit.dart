import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/app_user.dart';
import '../../repositories/auth_repository.dart';
import '../../utils/result.dart';
import 'auth_state.dart';

/// Логика входа, регистрации и выхода.
/// Cubit слушает Firebase: как только пользователь вошёл или вышел, меняется состояние,
/// и навигация сама переводит на нужный экран.
class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;
  late final StreamSubscription<AppUser?> _subscription;

  AuthCubit(this._repository) : super(const AuthState()) {
    _subscription = _repository.userChanges.listen(_onUserChanged);
  }

  void _onUserChanged(AppUser? user) {
    emit(user == null
        ? const AuthState(status: AuthStatus.unauthenticated)
        : AuthState(status: AuthStatus.authenticated, user: user));
  }

  Future<void> signIn(String email, String password) async {
    emit(state.copyWith(isLoading: true));
    final result = await _repository.signIn(email, password);
    if (result case Err(:final failure)) {
      emit(state.copyWith(isLoading: false, error: failure.message));
    }
    // при успехе состояние обновит поток userChanges
  }

  Future<void> signUp(String name, String email, String password) async {
    emit(state.copyWith(isLoading: true));
    final result = await _repository.signUp(name, email, password);
    if (result case Err(:final failure)) {
      emit(state.copyWith(isLoading: false, error: failure.message));
    }
  }

  Future<void> resetPassword(String email) async {
    emit(state.copyWith(isLoading: true));
    final result = await _repository.resetPassword(email);
    emit(switch (result) {
      Ok() => state.copyWith(isLoading: false, info: 'Письмо для смены пароля отправлено на $email'),
      Err(:final failure) => state.copyWith(isLoading: false, error: failure.message),
    });
  }

  /// Редактирование профиля: новое имя пользователя.
  /// [okText] — сообщение об успехе на языке приложения.
  Future<void> updateName(String name, String okText) async {
    emit(state.copyWith(isLoading: true));
    final result = await _repository.updateName(name);
    emit(switch (result) {
      Ok() => state.copyWith(isLoading: false, info: okText),
      Err(:final failure) => state.copyWith(isLoading: false, error: failure.message),
    });
  }

  /// Редактирование профиля: телефон (второе поле).
  Future<void> updatePhone(String phone, String okText) async {
    emit(state.copyWith(isLoading: true));
    final result = await _repository.updatePhone(phone);
    emit(switch (result) {
      Ok() => state.copyWith(isLoading: false, info: okText, user: state.user?.copyWith(phone: phone.trim())),
      Err(:final failure) => state.copyWith(isLoading: false, error: failure.message),
    });
  }

  Future<void> signOut() => _repository.signOut();

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
