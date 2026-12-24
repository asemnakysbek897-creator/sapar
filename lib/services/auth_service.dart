import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user.dart';

/// Сервис авторизации — единственное место, которое работает с Firebase Authentication.
class AuthService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  AuthService(this._auth, this._db);

  /// Поток: при входе приходит пользователь, при выходе — null.
  /// Firebase сам запоминает сессию, поэтому после перезапуска вход сохраняется.
  Stream<AppUser?> userChanges() => _auth.userChanges().asyncMap((user) async {
        final appUser = _toAppUser(user);
        if (appUser == null) return null;
        return appUser.copyWith(phone: await _loadPhone(appUser.uid));
      });

  /// Телефон из документа users/{uid}. Ошибка базы не мешает войти.
  Future<String> _loadPhone(String uid) async {
    try {
      final doc = await _db.collection('users').doc(uid).get();
      return (doc.data()?['phone'] as String?) ?? '';
    } catch (_) {
      return '';
    }
  }

  /// Второе редактируемое поле профиля — телефон (сохраняется в Firestore).
  Future<void> updatePhone(String phone) async {
    final user = _auth.currentUser;
    if (user == null) throw StateError('Нужно войти в аккаунт');
    await _db.collection('users').doc(user.uid).set({'phone': phone}, SetOptions(merge: true));
  }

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
