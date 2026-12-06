import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/review.dart';

/// Оценка места: средний балл из 5 и количество оценок.
class PlaceRating {
  final double average;
  final int count;

  const PlaceRating(this.average, this.count);
}

/// Отзывы в Firestore. Их видят все пользователи приложения.
///
/// Чтобы список мест быстро показывал звёзды, в документе places/{id}
/// хранятся сумма оценок и их количество. Они меняются в транзакции
/// вместе с самим отзывом.
class ReviewService {
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  ReviewService(this._db, this._auth);

  DocumentReference<Map<String, dynamic>> _place(String placeId) => _db.collection('places').doc(placeId);

  CollectionReference<Map<String, dynamic>> _reviews(String placeId) => _place(placeId).collection('reviews');

  Stream<List<Review>> watch(String placeId) => _reviews(placeId)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => s.docs.map(Review.fromDoc).toList());

  /// Оценки всех мест сразу — для звёзд на карточках.
  Stream<Map<String, PlaceRating>> watchRatings() => _db.collection('places').snapshots().map((s) => {
        for (final doc in s.docs)
          if (((doc.data()['ratingCount'] as num?)?.toInt() ?? 0) > 0)
            doc.id: PlaceRating(
              ((doc.data()['ratingSum'] as num?)?.toDouble() ?? 0) / (doc.data()['ratingCount'] as num).toDouble(),
              (doc.data()['ratingCount'] as num).toInt(),
            ),
      });

  Future<void> add(String placeId, int rating, String text) async {
    final user = _auth.currentUser;
    if (user == null) throw StateError('Сначала войдите в аккаунт');
    final name = (user.displayName?.trim().isNotEmpty ?? false)
        ? user.displayName!
        : (user.email ?? 'Путешественник').split('@').first;
    final review = Review(userId: user.uid, userName: name, rating: rating, text: text.trim());
    final ref = _reviews(placeId).doc();
    await _db.runTransaction((tx) async {
      final place = await tx.get(_place(placeId));
      final sum = (place.data()?['ratingSum'] as num?)?.toInt() ?? 0;
      final count = (place.data()?['ratingCount'] as num?)?.toInt() ?? 0;
      tx.set(_place(placeId), {'ratingSum': sum + rating, 'ratingCount': count + 1}, SetOptions(merge: true));
      tx.set(ref, review.toMap());
    });
  }

  Future<void> delete(String placeId, Review review) async {
    await _db.runTransaction((tx) async {
      final place = await tx.get(_place(placeId));
      final sum = (place.data()?['ratingSum'] as num?)?.toInt() ?? 0;
      final count = (place.data()?['ratingCount'] as num?)?.toInt() ?? 0;
      tx.set(
        _place(placeId),
        {'ratingSum': (sum - review.rating).clamp(0, 1 << 30), 'ratingCount': (count - 1).clamp(0, 1 << 30)},
        SetOptions(merge: true),
      );
      tx.delete(_reviews(placeId).doc(review.id));
    });
  }

  String? get currentUserId => _auth.currentUser?.uid;
}
