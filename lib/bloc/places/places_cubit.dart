import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/places_repository.dart';
import '../../services/review_service.dart';
import '../../utils/result.dart';
import '../../models/place.dart';
import 'places_state.dart';

/// Логика вкладки «Места»: загрузка из API, фильтр и поиск.
class PlacesCubit extends Cubit<PlacesState> {
  final PlacesRepository _repository;
  final ReviewService _reviews;
  StreamSubscription<Map<String, PlaceRating>>? _ratingsSub;
  bool _busy = false;
  String _lang = 'ru';

  PlacesCubit(this._repository, this._reviews) : super(const PlacesState()) {
    // Звёзды на карточках обновляются сами, когда кто-то оставил отзыв
    _ratingsSub = _reviews.watchRatings().listen(
          (ratings) => emit(state.copyWith(ratings: ratings)),
          onError: (Object e) => debugPrint('SAPAR оценки не загрузились: $e'),
        );
  }

  @override
  Future<void> close() {
    _ratingsSub?.cancel();
    return super.close();
  }

  /// [lang] — язык приложения: при смене языка места загружаются заново.
  Future<void> load({bool force = false, String? lang}) async {
    final langChanged = lang != null && lang != _lang;
    if (_busy || (!force && !langChanged && state.status == PlacesStatus.success)) return;
    _busy = true;
    if (lang != null) _lang = lang;
    if (state.all.isEmpty) emit(state.copyWith(status: PlacesStatus.loading));
    final result = await _repository.fetchPlaces(lang: _lang);
    switch (result) {
      case Ok(:final data):
        emit(state.copyWith(status: PlacesStatus.success, all: data));
      case Err(:final failure):
        debugPrint('SAPAR Википедия не ответила: ${failure.cause}');
        // Без интернета всё равно показываем каталог, только без фото.
        emit(state.copyWith(
          status: PlacesStatus.success,
          all: state.all.isEmpty ? _repository.catalog : state.all,
          error: failure.message,
        ));
    }
    _busy = false;
  }

  void selectCategory(PlaceCategory? category) => emit(state.copyWith(category: () => category));

  void search(String text) => emit(state.copyWith(query: text));
}
