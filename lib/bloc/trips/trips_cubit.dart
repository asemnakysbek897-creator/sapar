import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/booking.dart';
import '../../repositories/booking_repository.dart';
import '../../utils/result.dart';
import 'trips_state.dart';

/// Логика «Моих поездок»: слушает Firestore, меняет и отменяет брони.
class TripsCubit extends Cubit<TripsState> {
  final BookingRepository _repository;
  StreamSubscription<List<Booking>>? _subscription;

  TripsCubit(this._repository) : super(const TripsState());

  void start() {
    _subscription?.cancel();
    try {
      _subscription = _repository.watch().listen(
            (trips) => emit(state.copyWith(loading: false, trips: trips)),
            onError: (Object e) => emit(state.copyWith(loading: false, error: Failure.from(e).message)),
          );
    } catch (e) {
      emit(state.copyWith(loading: false, error: Failure.from(e).message));
    }
  }

  Future<void> update(Booking oldOne, Booking newOne) async {
    final result = await _repository.update(oldOne, newOne);
    emit(switch (result) {
      Ok() => state.copyWith(info: 'Поездка изменена'),
      Err(:final failure) => state.copyWith(error: failure.message),
    });
  }

  Future<void> cancel(Booking booking) async {
    final result = await _repository.cancel(booking);
    emit(switch (result) {
      Ok() => state.copyWith(info: 'Бронь отменена'),
      Err(:final failure) => state.copyWith(error: failure.message),
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
