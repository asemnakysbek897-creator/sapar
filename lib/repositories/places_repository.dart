import 'package:dio/dio.dart';

import '../models/place.dart';
import '../models/places_catalog.dart';
import '../models/wiki_response.dart';
import '../services/wiki_api.dart';
import '../utils/result.dart';
import '../l10n/content_tr.dart';

/// Репозиторий мест: соединяет свой каталог с данными из API Википедии.
class PlacesRepository {
  final WikiApi _api;
  final Dio _dio;
  List<Place> _cache = PlacesCatalog.all;

  PlacesRepository(this._api, this._dio);

  List<Place> get catalog => PlacesCatalog.all;

  /// Найти место по id (нужно экрану места).
  Place? byId(String id) {
    for (final place in _cache) {
      if (place.id == id) return place;
    }
    return null;
  }

  /// GET-запросы к Википедии: описания и фото всех мест.
  /// Википедия отдаёт описания максимум для 20 статей за раз,
  /// поэтому делим 30 мест на пачки по 15 и запрашиваем параллельно.
  ///
  /// [lang] — язык приложения. Для kk и en берём у русской статьи ссылку
  /// на статью этого языка (langlinks) и вторым запросом — её описание.
  Future<Result<List<Place>>> fetchPlaces({String lang = 'ru'}) => Result.guard(() async {
        final chunks = <List<Place>>[];
        for (var i = 0; i < catalog.length; i += 15) {
          chunks.add(catalog.sublist(i, i + 15 > catalog.length ? catalog.length : i + 15));
        }
        final responses = await Future.wait(chunks.map((chunk) => _api.getPages(_query(chunk, lang))));

        final renamed = <String, String>{};
        final pages = <String, WikiPage>{};
        for (final query in responses.map((r) => r.query).whereType<WikiQuery>()) {
          for (final r in [...query.normalized, ...query.redirects]) {
            renamed[r.from] = r.to;
          }
          for (final page in query.pages) {
            pages[page.title] = page;
          }
        }

        // Википедия может переименовать заголовок — идём по цепочке переименований
        String finalTitle(String title) {
          var current = title;
          for (var i = 0; i < 3 && renamed.containsKey(current); i++) {
            current = renamed[current]!;
          }
          return current;
        }

        var result = [
          for (final place in catalog)
            if (pages[finalTitle(place.wikiTitle)] case final page?)
              place.copyWith(extract: page.extract, imageUrl: page.thumbnail?.source)
            else
              place,
        ];

        if (lang != 'ru') {
          // Заголовок статьи на нужном языке для каждого места
          final localTitles = <String, String>{};
          for (final place in catalog) {
            final page = pages[finalTitle(place.wikiTitle)];
            for (final link in page?.langlinks ?? const <WikiLangLink>[]) {
              if (link.lang == lang) localTitles[place.id] = link.title;
            }
          }
          final local = await _fetchExtracts(lang, localTitles.values.toList());
          result = [
            for (final place in result)
              if (localTitles[place.id] case final t?)
                place.copyWith(
                  // Своё проверенное название, а если его нет — заголовок статьи
                  localName: trData(lang, place.name) != place.name ? trData(lang, place.name) : _cleanTitle(t),
                  extract: (local[t]?.isNotEmpty ?? false) ? local[t] : null,
                  extractLang: (local[t]?.isNotEmpty ?? false) ? lang : 'ru',
                )
              else
                place.copyWith(localName: trData(lang, place.name)),
          ];
        }
        _cache = result;
        return _cache;
      });

  /// Описания статей из Википедии на языке [lang] (kk.wikipedia.org, en.wikipedia.org).
  Future<Map<String, String>> _fetchExtracts(String lang, List<String> titles) async {
    if (titles.isEmpty) return {};
    final api = WikiApi(_dio, baseUrl: 'https://$lang.wikipedia.org/w/');
    final out = <String, String>{};
    for (var i = 0; i < titles.length; i += 15) {
      final part = titles.sublist(i, i + 15 > titles.length ? titles.length : i + 15);
      final res = await api.getPages({
        'action': 'query',
        'format': 'json',
        'formatversion': 2,
        'prop': 'extracts',
        'exintro': 1,
        'explaintext': 1,
        'exlimit': 'max',
        'redirects': 1,
        'titles': part.join('|'),
      });
      final q = res.query;
      if (q == null) continue;
      final back = {for (final r in [...q.normalized, ...q.redirects]) r.to: r.from};
      for (final page in q.pages) {
        out[back[page.title] ?? page.title] = page.extract.trim();
        out[page.title] = page.extract.trim();
      }
    }
    return out;
  }

  /// «Қайыңды (көл)» → «Қайыңды».
  static String _cleanTitle(String t) => t.replaceAll(RegExp(r'\s*\(.*?\)'), '').trim();

  Map<String, dynamic> _query(List<Place> places, String lang) => {
        'action': 'query',
        'format': 'json',
        'formatversion': 2,
        'prop': lang == 'ru' ? 'extracts|pageimages' : 'extracts|pageimages|langlinks',
        if (lang != 'ru') 'lllang': lang,
        if (lang != 'ru') 'lllimit': 'max',
        'exintro': 1,
        'explaintext': 1,
        'exlimit': 'max',
        'piprop': 'thumbnail',
        'pithumbsize': 800,
        'pilimit': 'max',
        'redirects': 1,
        'titles': places.map((p) => p.wikiTitle).join('|'),
      };
}
