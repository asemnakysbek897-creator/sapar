import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import 'branch.dart';
import 'tour_option.dart';

/// Бронирование поездки. Хранится в Firestore: users/{uid}/bookings/{id}.
/// Номер карты НЕ сохраняется — только последние 4 цифры.
class Booking extends Equatable {
  final String id;
  final String placeId;
  final String placeName;
  final TourOption tour;
  final DateTime date;
  final String time;
  final Branch branch;
  final TourLanguage language;
  final String guideName;
  final int people;
  final int pricePerPerson;
  final String code;
  final String? cardLast4;

  const Booking({
    this.id = '',
    required this.placeId,
    required this.placeName,
    required this.tour,
    required this.date,
    this.time = '08:00',
    this.branch = Branch.almaty,
    this.language = TourLanguage.ru,
    this.guideName = '',
    required this.people,
    required this.pricePerPerson,
    required this.code,
    this.cardLast4,
  });

  /// Итог считается сам: цена за человека × количество людей.
  int get total => pricePerPerson * people;

  /// Короткий код брони, например SPR-7KQ2XD.
  static String newCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = Random();
    return 'SPR-${List.generate(6, (_) => chars[random.nextInt(chars.length)]).join()}';
  }

  Map<String, dynamic> toMap() => {
        'placeId': placeId,
        'placeName': placeName,
        'tour': tour.name,
        'date': Timestamp.fromDate(date),
        'time': time,
        'branch': branch.name,
        'language': language.name,
        'guide': guideName,
        'people': people,
        'price': pricePerPerson,
        'total': total,
        'code': code,
        'cardLast4': cardLast4,
        'status': 'paid',
        'createdAt': FieldValue.serverTimestamp(),
      };

  factory Booking.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const {};
    return Booking(
      id: doc.id,
      placeId: data['placeId'] as String? ?? '',
      placeName: data['placeName'] as String? ?? '',
      tour: TourOption.values.firstWhere(
        (t) => t.name == data['tour'],
        orElse: () => TourOption.excursion,
      ),
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      time: data['time'] as String? ?? '08:00',
      branch: Branch.values.firstWhere((b) => b.name == data['branch'], orElse: () => Branch.almaty),
      language: TourLanguage.values.firstWhere((l) => l.name == data['language'], orElse: () => TourLanguage.ru),
      guideName: data['guide'] as String? ?? '',
      people: (data['people'] as num?)?.toInt() ?? 1,
      pricePerPerson: (data['price'] as num?)?.toInt() ?? 10000,
      code: data['code'] as String? ?? '',
      cardLast4: data['cardLast4'] as String?,
    );
  }

  Booking copyWith({String? id, DateTime? date, int? people, String? cardLast4}) => Booking(
        id: id ?? this.id,
        placeId: placeId,
        placeName: placeName,
        tour: tour,
        date: date ?? this.date,
        time: time,
        branch: branch,
        language: language,
        guideName: guideName,
        people: people ?? this.people,
        pricePerPerson: pricePerPerson,
        code: code,
        cardLast4: cardLast4 ?? this.cardLast4,
      );

  @override
  List<Object?> get props => [id, placeId, tour, date, time, branch, language, guideName, people, code, cardLast4];
}
