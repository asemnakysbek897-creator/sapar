import '../models/booking.dart';
import '../models/branch.dart';
import '../services/booking_service.dart';
import '../utils/result.dart';

/// Репозиторий бронирований: каждое действие возвращает Result, а не бросает ошибку.
class BookingRepository {
  final BookingService _service;

  BookingRepository(this._service);

  Stream<List<Booking>> watch() => _service.watch();

  Future<Result<int>> seatsLeft(String placeId, Branch branch, DateTime date) =>
      Result.guard(() => _service.seatsLeft(placeId, branch, date));

  Future<Result<Map<DateTime, int>>> seatsForDates(String placeId, Branch branch, List<DateTime> dates) =>
      Result.guard(() => _service.seatsForDates(placeId, branch, dates));

  Future<Result<Booking>> create(Booking booking) => Result.guard(() => _service.create(booking));

  Future<Result<bool>> update(Booking oldOne, Booking newOne) => Result.guard(() async {
        await _service.update(oldOne, newOne);
        return true;
      });

  Future<Result<bool>> cancel(Booking booking) => Result.guard(() async {
        await _service.delete(booking);
        return true;
      });
}
