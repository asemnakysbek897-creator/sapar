/// Формат поездки. Цены условные, для демонстрации. Питание включено в цену.
enum TourOption {
  excursion('Экскурсия с гидом', 'гид, чай', 5000, '🚶', ['10:00', '15:00'],
      ['☕ Чай с баурсаками и сухофруктами']),
  dayTour('Тур на один день', 'автобус, гид, обед', 9000, '🚐', ['07:00', '08:30'],
      ['🍲 Обед: бешбармак или плов, салат, чай', '🥤 Вода и перекус в автобусе']),
  twoDays('Тур на 2 дня', 'автобус, гид, ночёвка, питание', 25000, '🏕️', ['07:00', '09:00'],
      ['🍳 Завтрак', '🍲 Обед оба дня: казахская кухня', '🔥 Ужин у костра: шашлык и лепёшки', '☕ Чай с баурсаками']),
  combo('Комбо-тур', 'автобус, гид, гостиницы, питание', 0, '🗺️', ['08:00'],
      ['🍳 Завтраки в гостинице', '🍲 Обеды в кафе с казахской кухней', '🍽️ Ужины']);

  const TourOption(this.title, this.includes, this.pricePerPerson, this.emoji, this.departures, this.meals);
  final String title;
  final String includes;
  final int pricePerPerson;
  final String emoji;

  /// Во сколько можно выехать.
  final List<String> departures;

  /// Что едят во время тура.
  final List<String> meals;

  /// Можно ли за этот формат съездить из города, если до места [hours] часов.
  bool fits(double hours) => switch (this) {
        TourOption.excursion => hours <= 3,
        TourOption.dayTour => hours <= 5,
        TourOption.twoDays => true,
        TourOption.combo => false, // комбо бронируется отдельно
      };

  /// Форматы для одного места (без комбо).
  static const single = [TourOption.excursion, TourOption.dayTour, TourOption.twoDays];

  /// Цена за человека зависит от дороги: чем дальше от филиала, тем дороже
  /// (бензин, время водителя и гида). Округляем до 500 ₸. Цены условные.
  int priceFor(double hours) {
    final raw = switch (this) {
      // В своём городе — как обычная городская прогулка с гидом
      TourOption.excursion => hours <= 1 ? 3000 : 5000 + 500 * hours,
      TourOption.dayTour => 9000 + 1200 * hours,
      TourOption.twoDays => 25000 + 900 * hours,
      TourOption.combo => 0,
    };
    return (raw / 500).round() * 500;
  }
}
