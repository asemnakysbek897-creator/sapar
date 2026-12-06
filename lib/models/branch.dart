import 'place.dart';
import 'tour_option.dart';

/// Три филиала «Сапар»: откуда выезжают группы и где собираются.
enum Branch {
  almaty('Алматы', 'Алматы', 'площадь Республики, у монумента Независимости'),
  astana('Астана', 'Астаны', 'у монумента «Байтерек», со стороны бульвара Нуржол'),
  shymkent('Шымкент', 'Шымкента', 'площадь Ордабасы, у стелы');

  const Branch(this.city, this.fromCity, this.meetingPoint);
  final String city;
  final String fromCity; // «из Алматы», «из Астаны»
  final String meetingPoint;

  /// Примерное время в пути на автобусе (часов) до региона места.
  static const _hours = <Branch, Map<String, double>>{
    Branch.almaty: {
      'Алматы': 0.5, 'Алматинская область': 3, 'Жетысуская область': 4, 'Жамбылская область': 7,
      'Туркестанская область': 10, 'Карагандинская область': 12, 'Кызылординская область': 15,
      'Астана': 14, 'Акмолинская область': 15, 'Павлодарская область': 16, 'Мангистауская область': 30,
    },
    Branch.astana: {
      'Астана': 0.5, 'Акмолинская область': 3, 'Карагандинская область': 3, 'Павлодарская область': 5,
      'Алматы': 14, 'Алматинская область': 15, 'Жетысуская область': 15, 'Жамбылская область': 14,
      'Туркестанская область': 16, 'Кызылординская область': 14, 'Мангистауская область': 28,
    },
    Branch.shymkent: {
      'Туркестанская область': 2, 'Жамбылская область': 3, 'Кызылординская область': 6, 'Алматы': 10,
      'Алматинская область': 11, 'Жетысуская область': 12, 'Карагандинская область': 14, 'Астана': 16,
      'Акмолинская область': 17, 'Павлодарская область': 20, 'Мангистауская область': 22,
    },
  };

  double hoursTo(Place place) => _hours[this]?[place.region] ?? 10;

  /// Ближайший филиал к месту — выбирается по умолчанию.
  static Branch nearest(Place place) =>
      Branch.values.reduce((a, b) => a.hoursTo(place) <= b.hoursTo(place) ? a : b);

  /// Самый дешёвый тур к месту среди всех филиалов — для надписи «от … ₸».
  static int minPrice(Place place) {
    var best = 1 << 30;
    for (final b in Branch.values) {
      final h = b.hoursTo(place);
      for (final t in TourOption.single) {
        if (t.fits(h) && t.priceFor(h) < best) best = t.priceFor(h);
      }
    }
    return best;
  }
}

/// Язык экскурсии.
enum TourLanguage {
  kk('Қазақша', '🇰🇿'),
  ru('Русский', '🇷🇺'),
  en('English', '🇬🇧');

  const TourLanguage(this.label, this.flag);
  final String label;
  final String flag;
}
