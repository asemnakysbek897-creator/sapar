import 'package:firebase_ai/firebase_ai.dart';

import '../l10n/content_tr.dart';
import '../models/branch.dart';
import '../models/combo.dart';
import '../repositories/places_repository.dart';

/// AI-гид «Сапар» на Gemini через Firebase AI Logic.
/// Ключ API не хранится в приложении: запрос идёт через Firebase
/// (в консоли: AI Logic → Gemini Developer API).
class AiGuideService {
  /// Модель Gemini. Работает без платёжной карты (тариф Spark).
  static const modelName = 'gemini-3.5-flash-lite';

  final PlacesRepository _places;
  ChatSession? _chat;
  String? _chatLang;

  AiGuideService(this._places);

  /// Ответ гида приходит кусочками (stream), как печатает человек.
  Stream<String> ask(String text, String lang) async* {
    final stream = _session(lang).sendMessageStream(Content.text(text));
    await for (final chunk in stream) {
      final part = chunk.text;
      if (part != null && part.isNotEmpty) yield part;
    }
  }

  /// Новый разговор (кнопка «Очистить»).
  void reset() => _chat = null;

  ChatSession _session(String lang) {
    if (_chat == null || _chatLang != lang) {
      final model = FirebaseAI.googleAI().generativeModel(
        model: modelName,
        systemInstruction: Content.system(_instruction(lang)),
        generationConfig: GenerationConfig(temperature: 0.6, maxOutputTokens: 700),
      );
      _chat = model.startChat();
      _chatLang = lang;
    }
    return _chat!;
  }

  /// Инструкция для модели: кто она, на каком языке отвечать и наш каталог.
  /// Каталог даём прямо в инструкции, чтобы гид советовал только то, что есть в приложении.
  String _instruction(String lang) {
    final language = switch (lang) {
      'kk' => 'Kazakh (қазақ тілі)',
      'en' => 'English',
      _ => 'Russian',
    };
    // Название кнопки бронирования на языке приложения
    final bookButton = switch (lang) {
      'kk' => 'Сапарды брондау',
      'en' => 'Book a trip',
      _ => 'Забронировать поездку',
    };
    final places = _places.catalog.map((p) {
      final b = Branch.nearest(p);
      return '- ${p.id} | ${trData(lang, p.name)} | ${p.region} | ${p.category.name} | '
          'nearest branch: ${b.city} | from ${Branch.minPrice(p)} KZT | ${p.short}';
    }).join('\n');
    final combos = Combo.all
        .map((c) => '- ${c.id} | ${trData(lang, c.title)} | ${c.days.length} days | start: ${c.hub.city} | '
            'from ${c.basePrice} KZT | ${trData(lang, c.summary)}')
        .join('\n');

    return '''
You are "Sapar AI guide", a friendly travel guide inside the Sapar app (a guide to tourist places of Kazakhstan).
Always answer in $language, even if the user writes in another language.

Rules:
- Recommend ONLY places and combo tours from the catalog below. Do not invent places, prices or hotels.
- Every time you mention a catalog place, put its id in double square brackets right after the name, e.g. "Charyn Canyon [[charyn]]". For combo tours use [[combo:ID]].
- The app has 3 branches: Almaty, Astana, Shymkent. Tours start from a branch; the price depends on the distance. Prices are demo prices of a student app.
- Tour formats: guided excursion (only if 3 h or less from the branch), one-day tour (up to 5 h), 2-day tour (any distance), combo tours (several places in several days).
- To book, the user opens the place and taps "$bookButton"; payment in the app is a demo.
- Give practical tips: best season, what to take, how long to travel. Keep answers short: up to 120 words, simple lists are welcome.
- If the question is not about travel in Kazakhstan, answer briefly and suggest a trip idea.

Places (id | name | region | category | nearest branch | price | short description):
$places

Combo tours (id | title | days | start | price | description):
$combos
''';
  }
}
