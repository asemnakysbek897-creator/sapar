import 'package:equatable/equatable.dart';

import '../../models/place.dart';
import '../../services/review_service.dart';

enum PlacesStatus { loading, success, failure }

/// Состояние вкладки «Места»: список, выбранная категория и текст поиска.
class PlacesState extends Equatable {
  final PlacesStatus status;
  final List<Place> all;
  final PlaceCategory? category;
  final String query;
  final String? error;
  final Map<String, PlaceRating> ratings;

  const PlacesState({
    this.status = PlacesStatus.loading,
    this.all = const [],
    this.category,
    this.query = '',
    this.error,
    this.ratings = const {},
  });

  /// Места после фильтра по категории и поиску.
  List<Place> get visible {
    final q = query.trim().toLowerCase();
    return all
        .where((p) => category == null || p.category == category)
        .where((p) => q.isEmpty || p.name.toLowerCase().contains(q) || p.title.toLowerCase().contains(q) || p.region.toLowerCase().contains(q))
        .toList();
  }

  PlacesState copyWith({
    PlacesStatus? status,
    List<Place>? all,
    PlaceCategory? Function()? category,
    String? query,
    String? error,
    Map<String, PlaceRating>? ratings,
  }) =>
      PlacesState(
        status: status ?? this.status,
        all: all ?? this.all,
        category: category != null ? category() : this.category,
        query: query ?? this.query,
        error: error,
        ratings: ratings ?? this.ratings,
      );

  @override
  List<Object?> get props => [status, all, category, query, error, ratings];
}
