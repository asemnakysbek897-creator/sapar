import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/favorites_service.dart';

/// Состояние: список id избранных мест (порядок — когда добавили).
class FavoritesState {
  final List<String> ids;
  final bool loading;

  const FavoritesState({this.ids = const [], this.loading = true});

  bool contains(String id) => ids.contains(id);
}

/// Логика избранного. Один на всё приложение: сердечки на всех экранах
/// показывают одно и то же. При смене аккаунта список меняется сам.
class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesService _service;
  StreamSubscription<User?>? _userSub;
  StreamSubscription<List<String>>? _favSub;

  FavoritesCubit(this._service) : super(const FavoritesState()) {
    _userSub = _service.userChanges.listen((user) {
      _favSub?.cancel();
      if (user == null) {
        emit(const FavoritesState(loading: false));
        return;
      }
      _favSub = _service.watch(user.uid).listen(
            (ids) => emit(FavoritesState(ids: ids, loading: false)),
            onError: (Object e) => debugPrint('SAPAR избранное не загрузилось: $e'),
          );
    });
  }

  /// Нажали на сердечко: сразу меняем на экране, потом сохраняем в базе.
  Future<void> toggle(String placeId) async {
    final was = state.contains(placeId);
    emit(FavoritesState(
      ids: was ? state.ids.where((id) => id != placeId).toList() : [placeId, ...state.ids],
      loading: false,
    ));
    try {
      was ? await _service.remove(placeId) : await _service.add(placeId);
    } catch (e) {
      debugPrint('SAPAR избранное не сохранилось: $e');
    }
  }

  @override
  Future<void> close() {
    _userSub?.cancel();
    _favSub?.cancel();
    return super.close();
  }
}
