import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Отзыв пользователя о месте: places/{placeId}/reviews/{id} в Firestore.
class Review extends Equatable {
  final String id;
  final String userId;
  final String userName;
  final int rating;
  final String text;
  final DateTime? createdAt;

  const Review({
    this.id = '',
    required this.userId,
    required this.userName,
    required this.rating,
    required this.text,
    this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'userName': userName,
        'rating': rating,
        'text': text,
        'createdAt': FieldValue.serverTimestamp(),
      };

  factory Review.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const {};
    return Review(
      id: doc.id,
      userId: d['userId'] as String? ?? '',
      userName: d['userName'] as String? ?? 'Путешественник',
      rating: (d['rating'] as num?)?.toInt() ?? 5,
      text: d['text'] as String? ?? '',
      createdAt: (d['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  @override
  List<Object?> get props => [id, rating, text, createdAt];
}
