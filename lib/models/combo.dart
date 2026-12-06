import 'branch.dart';

/// Один день комбо-тура: какие места посещаем и что происходит.
class ComboDay {
  final String title;
  final List<String> placeIds;
  final List<String> plan;

  const ComboDay(this.title, this.placeIds, this.plan);
}

/// Комбо-тур: несколько мест за несколько дней по удобному маршруту.
class Combo {
  final String id;
  final String title;
  final String emoji;
  final Branch hub; // в каком городе начинается
  final int basePrice; // за человека, для жителей этого города
  final String summary;
  final List<ComboDay> days;

  const Combo({
    required this.id,
    required this.title,
    required this.emoji,
    required this.hub,
    required this.basePrice,
    required this.summary,
    required this.days,
  });

  int get placesCount => days.expand((d) => d.placeIds).toSet().length;

  /// Гостям из другого филиала добавляем дорогу поездом туда и обратно.
  int transferFrom(Branch from) {
    if (from == hub) return 0;
    final pair = {from, hub};
    if (pair.containsAll({Branch.almaty, Branch.shymkent})) return 18000;
    return 26000; // Астана ↔ Алматы или Шымкент
  }

  int priceFrom(Branch from) => basePrice + transferFrom(from);

  static Combo? byId(String id) {
    for (final c in all) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// Цены условные, приложение учебное.
  static const all = [
    Combo(
      id: 'almaty4',
      title: 'Алматы и горы',
      emoji: '🏔️',
      hub: Branch.almaty,
      basePrice: 89000,
      summary: 'Город, горы, озёра и каньон: всё главное вокруг Алматы за 4 дня',
      days: [
        ComboDay('День 1 · Горы над городом', ['medeu', 'shymbulak', 'gorelnik', 'koktobe'], [
          '08:00 🚌 Выезд, утро на катке Медеу',
          '10:30 🚡 Канатная дорога на Шымбулак',
          '13:00 🍲 Обед в горах',
          '14:30 🥾 Прогулка к Горельнику',
          '18:30 🌇 Закат на Кок-Тобе, ужин',
        ]),
        ComboDay('День 2 · Озеро и ельник', ['bao', 'oikaragai'], [
          '08:00 🚌 Выезд к Большому Алматинскому озеру',
          '12:00 🍲 Обед',
          '13:30 🌲 Ой-Карагай: прогулка по лесу',
          '18:00 🏨 Возвращение в Алматы',
        ]),
        ComboDay('День 3 · Чарынский каньон', ['charyn'], [
          '07:00 🚌 Выезд на восток',
          '10:00 🏜️ Долина замков, спуск к реке Чарын',
          '14:00 🍲 Обед',
          '17:00 🏡 Ночёвка в гостевом доме в Саты',
        ]),
        ComboDay('День 4 · Кольсай и Каинды', ['kolsai', 'kaindy'], [
          '08:00 🥾 Кольсайские озёра',
          '13:00 🍲 Обед',
          '14:30 🌲 Озеро Каинды с затопленным лесом',
          '21:00 🏠 Возвращение в Алматы',
        ]),
      ],
    ),
    Combo(
      id: 'zhetysu2',
      title: 'Жетысу: пески и петроглифы',
      emoji: '🏜️',
      hub: Branch.almaty,
      basePrice: 49000,
      summary: 'Древние рисунки Тамгалы, горы Актау и Поющий бархан',
      days: [
        ComboDay('День 1 · Тамгалы и Алтын-Эмель', ['tamgaly', 'altynemel'], [
          '07:00 🚌 Выезд из Алматы',
          '09:30 🪨 Петроглифы Тамгалы',
          '13:00 🍲 Обед',
          '17:00 🏕️ Алтын-Эмель, ночёвка на кордоне',
        ]),
        ComboDay('День 2 · Поющий бархан', ['singingdune'], [
          '06:30 🌅 Рассвет на бархане',
          '09:00 🍳 Завтрак',
          '11:00 🎨 Разноцветные горы Актау',
          '20:00 🏠 Возвращение в Алматы',
        ]),
      ],
    ),
    Combo(
      id: 'astana3',
      title: 'Столица и Бурабай',
      emoji: '🏙️',
      hub: Branch.astana,
      basePrice: 69000,
      summary: 'Главные символы Астаны и сосновые озёра Бурабая',
      days: [
        ComboDay('День 1 · Астана', ['baiterek', 'pyramid', 'hazret', 'khanshatyr'], [
          '09:00 🏙️ Байтерек, смотровая площадка',
          '11:00 🔺 Дворец мира и согласия',
          '13:00 🍲 Обед',
          '14:30 🕌 Мечеть Хазрет Султан',
          '17:00 🛍️ Хан Шатыр, вечер свободный',
        ]),
        ComboDay('День 2 · Бурабай', ['burabay'], [
          '08:00 🚌 Выезд в Бурабай',
          '11:00 🌲 Озеро Боровое и скала Жумбактас',
          '14:00 🍲 Обед',
          '19:00 🔥 Ужин, ночёвка в гостинице',
        ]),
        ComboDay('День 3 · Бурабай → Астана', ['burabay'], [
          '09:00 🥾 Подъём на смотровую Окжетпес',
          '13:00 🍲 Обед',
          '17:00 🏠 Возвращение в Астану',
        ]),
      ],
    ),
    Combo(
      id: 'saryarka3',
      title: 'Сарыарка: Каркаралы и Баянаул',
      emoji: '🌲',
      hub: Branch.astana,
      basePrice: 64000,
      summary: 'Два горно-лесных оазиса посреди степи',
      days: [
        ComboDay('День 1 · Каркаралы', ['karkaraly'], [
          '07:00 🚌 Выезд из Астаны',
          '12:00 🥾 Тропы Каркаралинского парка',
          '19:00 🏡 Ночёвка',
        ]),
        ComboDay('День 2 · Баянаул', ['bayanaul'], [
          '08:00 🚌 Переезд в Баянаул',
          '13:00 🏞️ Озеро Жасыбай и скалы',
          '19:00 🔥 Ужин у костра',
        ]),
        ComboDay('День 3 · Баянаул → Астана', ['bayanaul'], [
          '09:00 🥾 Прогулка к скале Конуршакша',
          '13:00 🍲 Обед',
          '19:00 🏠 Возвращение в Астану',
        ]),
      ],
    ),
    Combo(
      id: 'silkroad3',
      title: 'Шёлковый путь',
      emoji: '🕌',
      hub: Branch.shymkent,
      basePrice: 59000,
      summary: 'Туркестан, Отрар, Сауран и горы Аксу-Жабаглы',
      days: [
        ComboDay('День 1 · Туркестан', ['yasawi'], [
          '08:00 🚌 Выезд из Шымкента',
          '10:30 🕌 Мавзолей Ходжи Ахмеда Ясави',
          '13:00 🍲 Обед',
          '19:00 🌃 Вечерний Туркестан, ночёвка',
        ]),
        ComboDay('День 2 · Отрар и Сауран', ['otrar', 'sauran'], [
          '09:00 🏛️ Городище Отрар',
          '13:00 🍲 Обед',
          '15:00 🏰 Крепость Сауран',
          '20:00 🏠 Возвращение в Шымкент',
        ]),
        ComboDay('День 3 · Аксу-Жабаглы', ['aksu'], [
          '07:00 🚌 Выезд в горы',
          '10:00 🌷 Каньон Аксу и тропы заповедника',
          '14:00 🍲 Обед',
          '19:00 🏠 Возвращение в Шымкент',
        ]),
      ],
    ),
  ];
}
