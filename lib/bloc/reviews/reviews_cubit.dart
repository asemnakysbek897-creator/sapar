import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/review.dart';
import '../../services/review_service.dart';
import '../../utils/result.dart';

class ReviewsState extends Equatable {
  final bool loading;
  final List<Review> reviews;
  final String? error;

  const ReviewsState({this.loading = true, this.reviews = const [], this.error});

  /// Средняя оценка, например 4.6.
  double get average =>
      reviews.isEmpty ? 0 : reviews.map((r) => r.rating).reduce((a, b) => a + b) / reviews.length;

  @override
  List<Object?> get props => [loading, reviews, error];
}

/// Отзывы одного места: слушает Firestore, добавляет и удаляет свой отзыв.
class ReviewsCubit extends Cubit<ReviewsState> {
  final ReviewService _service;
  final String placeId;
  StreamSubscription<List<Review>>? _sub;

  ReviewsCubit(this._service, this.placeId) : super(const ReviewsState());

  String? get myId => _service.currentUserId;

  void start() {
    _sub = _service.watch(placeId).listen(
          (list) => emit(ReviewsState(loading: false, reviews: list)),
          onError: (Object e) =>
              emit(ReviewsState(loading: false, reviews: state.reviews, error: Failure.from(e).message)),
        );
  }

  Future<String?> add(int rating, String text) async {
    final result = await Result.guard(() async {
      await _service.add(placeId, rating, text);
      return true;
    });
    return switch (result) { Ok() => null, Err(:final failure) => failure.message };
  }

  Future<void> delete(Review review) => _service.delete(placeId, review);

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
