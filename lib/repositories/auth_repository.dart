import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user.dart';
import '../services/auth_service.dart';
import '../utils/result.dart';

/// Репозиторий авторизации: вызывает сервис и превращает ошибки Firebase
/// в понятные сообщения на русском.
class AuthRepository {
  final AuthService _service;

  AuthRepository(this._service);

  Stream<AppUser?> get userChanges => _service.userChanges();
  AppUser? get currentUser => _service.currentUser;

  Future<Result<AppUser>> signIn(String email, String password) =>
      _run(() => _service.signIn(email.trim(), password));

  Future<Result<AppUser>> signUp(String name, String email, String password) =>
      _run(() => _service.signUp(name.trim(), email.trim(), password));

  Future<Result<bool>> updateName(String name) => _run(() async {
        await _service.updateName(name.trim());
        return true;
      });

  Future<Result<bool>> updatePhone(String phone) => _run(() async {
        await _service.updatePhone(phone.trim());
        return true;
      });

  Future<Result<bool>> resetPassword(String email) => _run(() async {
        await _service.resetPassword(email.trim());
        return true;
      });

  Future<void> signOut() => _service.signOut();

  Future<Result<T>> _run<T>(Future<T> Function() action) async {
    try {
      return Ok(await action());
    } on FirebaseAuthException catch (e) {
      return Err(Failure(_message(e.code), e));
    } catch (e) {
      return Err(Failure.from(e));
    }
  }

  /// Коды ошибок Firebase → текст для пользователя.
  String _message(String code) => switch (code) {
        'invalid-email' => 'Некорректный email',
        'user-disabled' => 'Аккаунт заблокирован',
        'user-not-found' || 'wrong-password' || 'invalid-credential' => 'Неверный email или пароль',
        'email-already-in-use' => 'Этот email уже зарегистрирован',
        'weak-password' => 'Пароль слишком простой: минимум 6 символов',
        'too-many-requests' => 'Слишком много попыток. Подождите немного',
        'network-request-failed' => 'Нет подключения к интернету',
        _ => 'Ошибка авторизации ($code)',
      };
}
