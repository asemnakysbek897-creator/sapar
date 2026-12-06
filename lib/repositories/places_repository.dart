import '../models/place.dart';
import '../models/places_catalog.dart';
import '../models/wiki_response.dart';
import '../services/wiki_api.dart';
import '../utils/result.dart';

/// Репозиторий мест: соединяет свой каталог с данными из API Википедии.
class PlacesRepository {
  final WikiApi _api;
  List<Place> _cache = PlacesCatalog.all;

  PlacesRepository(this._api);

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
  Future<Result<List<Place>>> fetchPlaces() => Result.guard(() async {
        final chunks = <List<Place>>[];
        for (var i = 0; i < catalog.length; i += 15) {
          chunks.add(catalog.sublist(i, i + 15 > catalog.length ? catalog.length : i + 15));
        }
        final responses = await Future.wait(chunks.map((chunk) => _api.getPages(_query(chunk))));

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

        _cache = [
          for (final place in catalog)
            if (pages[finalTitle(place.wikiTitle)] case final page?)
              place.copyWith(extract: page.extract, imageUrl: page.thumbnail?.source)
            else
              place,
        ];
        return _cache;
      });

  Map<String, dynamic> _query(List<Place> places) => {
        'action': 'query',
        'format': 'json',
        'formatversion': 2,
        'prop': 'extracts|pageimages',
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
