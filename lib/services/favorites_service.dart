import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Избранные места пользователя: users/{uid}/favorites/{placeId} в Firestore.
class FavoritesService {
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  FavoritesService(this._db, this._auth);

  Stream<User?> get userChanges => _auth.authStateChanges();

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _db.collection('users').doc(uid).collection('favorites');

  /// Read: id избранных мест, новые сверху. Обновляется само.
  Stream<List<String>> watch(String uid) => _col(uid)
      .orderBy('addedAt', descending: true)
      .snapshots()
      .map((s) => s.docs.map((d) => d.id).toList());

  /// Create
  Future<void> add(String placeId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _col(uid).doc(placeId).set({'placeId': placeId, 'addedAt': FieldValue.serverTimestamp()});
  }

  /// Delete
  Future<void> remove(String placeId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _col(uid).doc(placeId).delete();
  }
}
