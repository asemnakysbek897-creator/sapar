import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user.dart';

/// Сервис авторизации — единственное место, которое работает с Firebase Authentication.
class AuthService {
  final FirebaseAuth _auth;

  AuthService(this._auth);

  /// Поток: при входе приходит пользователь, при выходе — null.
  /// Firebase сам запоминает сессию, поэтому после перезапуска вход сохраняется.
  Stream<AppUser?> userChanges() => _auth.userChanges().map(_toAppUser);

  AppUser? get currentUser => _toAppUser(_auth.currentUser);

  Future<AppUser> signIn(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
    return _toAppUser(cred.user)!;
  }

  Future<AppUser> signUp(String name, String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await cred.user!.updateDisplayName(name);
    await cred.user!.reload();
    return _toAppUser(_auth.currentUser)!;
  }

  /// Новое имя в профиле Firebase. После reload поток userChanges
  /// присылает обновлённого пользователя — экран обновится сам.
  Future<void> updateName(String name) async {
    final user = _auth.currentUser;
    if (user == null) throw StateError('Нужно войти в аккаунт');
    await user.updateDisplayName(name);
    await user.reload();
  }

  Future<void> resetPassword(String email) => _auth.sendPasswordResetEmail(email: email);

  Future<void> signOut() => _auth.signOut();

  AppUser? _toAppUser(User? user) => user == null
      ? null
      : AppUser(uid: user.uid, email: user.email ?? '', name: user.displayName ?? '');
}
