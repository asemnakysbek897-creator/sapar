import 'package:equatable/equatable.dart';

import '../../models/booking.dart';

/// Состояние вкладки «Поездки».
class TripsState extends Equatable {
  final bool loading;
  final List<Booking> trips;
  final String? error;
  final String? info;

  const TripsState({this.loading = true, this.trips = const [], this.error, this.info});

  TripsState copyWith({bool? loading, List<Booking>? trips, String? error, String? info}) => TripsState(
        loading: loading ?? this.loading,
        trips: trips ?? this.trips,
        error: error,
        info: info,
      );

  @override
  List<Object?> get props => [loading, trips, error, info];
}
