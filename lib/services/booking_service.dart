import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/booking.dart';
import '../models/branch.dart';
import '../utils/result.dart';

/// Работа с Firestore: CRUD бронирований и подсчёт свободных мест.
///
/// В группе на одну дату максимум [capacity] человек.
/// Занятые места лежат в tours/{placeId}_{ГГГГММДД}.taken и меняются
/// в транзакции — так два человека не займут последнее место одновременно.
class BookingService {
  static const capacity = 20; // большой туристический автобус

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  BookingService(this._db, this._auth);

  CollectionReference<Map<String, dynamic>> get _bookings {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw const AppException('Сначала войдите в аккаунт');
    return _db.collection('users').doc(uid).collection('bookings');
  }

  /// Группа = место + филиал + дата, например charyn_almaty_20261220.
  DocumentReference<Map<String, dynamic>> _tour(String placeId, Branch branch, DateTime date) {
    final key = '${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}';
    return _db.collection('tours').doc('${placeId}_${branch.name}_$key');
  }

  /// Сколько мест свободно в группе на эту дату.
  Future<int> seatsLeft(String placeId, Branch branch, DateTime date) async {
    final snap = await _tour(placeId, branch, date).get();
    final taken = (snap.data()?['taken'] as num?)?.toInt() ?? 0;
    return (capacity - taken).clamp(0, capacity);
  }

  /// Свободные места сразу на несколько дат (для полоски дат).
  Future<Map<DateTime, int>> seatsForDates(String placeId, Branch branch, List<DateTime> dates) async {
    final values = await Future.wait(dates.map((d) => seatsLeft(placeId, branch, d)));
    return {for (var i = 0; i < dates.length; i++) dates[i]: values[i]};
  }

  /// Read: список поездок, обновляется сам при любом изменении в базе.
  Stream<List<Booking>> watch() =>
      _bookings.orderBy('date').snapshots().map((s) => s.docs.map(Booking.fromDoc).toList());

  /// Create: занять места и сохранить бронь — всё в одной транзакции.
  Future<Booking> create(Booking booking) async {
    final ref = _bookings.doc();
    final tour = _tour(booking.placeId, booking.branch, booking.date);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(tour);
      final taken = (snap.data()?['taken'] as num?)?.toInt() ?? 0;
      if (taken + booking.people > capacity) {
        throw AppException('На эту дату осталось мест: ${capacity - taken}');
      }
      tx.set(tour, {'taken': taken + booking.people}, SetOptions(merge: true));
      tx.set(ref, booking.toMap());
    });
    return booking.copyWith(id: ref.id);
  }

  /// Update: новая дата или количество людей. Места пересчитываются.
  Future<void> update(Booking oldOne, Booking newOne) async {
    final oldTour = _tour(oldOne.placeId, oldOne.branch, oldOne.date);
    final newTour = _tour(newOne.placeId, newOne.branch, newOne.date);
    await _db.runTransaction((tx) async {
      final oldSnap = await tx.get(oldTour);
      final newSnap = oldTour.path == newTour.path ? oldSnap : await tx.get(newTour);
      final oldTaken = (oldSnap.data()?['taken'] as num?)?.toInt() ?? 0;
      if (oldTour.path == newTour.path) {
        final taken = oldTaken - oldOne.people + newOne.people;
        if (taken > capacity) throw AppException('Свободно только ${capacity - oldTaken + oldOne.people} мест');
        tx.set(oldTour, {'taken': taken}, SetOptions(merge: true));
      } else {
        final newTaken = (newSnap.data()?['taken'] as num?)?.toInt() ?? 0;
        if (newTaken + newOne.people > capacity) {
          throw AppException('На новую дату осталось мест: ${capacity - newTaken}');
        }
        tx.set(oldTour, {'taken': (oldTaken - oldOne.people).clamp(0, capacity)}, SetOptions(merge: true));
        tx.set(newTour, {'taken': newTaken + newOne.people}, SetOptions(merge: true));
      }
      tx.update(_bookings.doc(newOne.id), {
        'date': Timestamp.fromDate(newOne.date),
        'people': newOne.people,
        'total': newOne.total,
      });
    });
  }

  /// Delete: отмена брони, места освобождаются.
  Future<void> delete(Booking booking) async {
    final tour = _tour(booking.placeId, booking.branch, booking.date);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(tour);
      final taken = (snap.data()?['taken'] as num?)?.toInt() ?? 0;
      tx.set(tour, {'taken': (taken - booking.people).clamp(0, capacity)}, SetOptions(merge: true));
      tx.delete(_bookings.doc(booking.id));
    });
  }
}
