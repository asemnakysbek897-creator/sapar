import 'package:equatable/equatable.dart';

import '../../models/booking.dart';

enum PaymentStatus { idle, processing, success, failure }

/// Состояние оплаты: ждём, идёт оплата, оплачено или ошибка.
class PaymentState extends Equatable {
  final PaymentStatus status;
  final Booking? booking;
  final String? error;

  const PaymentState({this.status = PaymentStatus.idle, this.booking, this.error});

  @override
  List<Object?> get props => [status, booking, error];
}
