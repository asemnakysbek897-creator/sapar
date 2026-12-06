import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/booking.dart';
import '../../repositories/booking_repository.dart';
import '../../utils/card_validators.dart';
import '../../utils/result.dart';
import 'payment_state.dart';

/// Демо-оплата: «банк» думает 2 секунды, потом бронь сохраняется в Firestore.
/// Настоящие деньги не списываются, номер карты никуда не отправляется.
class PaymentCubit extends Cubit<PaymentState> {
  final BookingRepository _repository;

  PaymentCubit(this._repository) : super(const PaymentState());

  Future<void> pay(Booking draft, String cardNumber) async {
    final digits = cardNumber.replaceAll(' ', '');
    emit(const PaymentState(status: PaymentStatus.processing));
    await Future<void>.delayed(const Duration(seconds: 2)); // имитация ответа банка

    if (!CardValidators.luhn(digits)) {
      emit(const PaymentState(status: PaymentStatus.failure, error: 'Банк отклонил карту'));
      return;
    }
    final result = await _repository.create(draft.copyWith(cardLast4: digits.substring(digits.length - 4)));
    switch (result) {
      case Ok(:final data):
        emit(PaymentState(status: PaymentStatus.success, booking: data));
      case Err(:final failure):
        emit(PaymentState(status: PaymentStatus.failure, error: failure.message));
    }
  }

  void retry() => emit(const PaymentState());
}
