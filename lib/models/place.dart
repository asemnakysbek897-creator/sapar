import 'package:equatable/equatable.dart';

/// Категория места: у каждой своё название и эмодзи.
enum PlaceCategory {
  nature('Природа', '🏔️'),
  history('История', '🕌'),
  city('Города', '🏙️');

  const PlaceCategory(this.label, this.emoji);
  final String label;
  final String emoji;
}

/// Модель туристического места.
/// Основа (название, регион, категория) хранится в приложении,
/// а фото и подробное описание приходят из API Википедии.
class Place extends Equatable {
  final String id;
  final String name;
  final String wikiTitle;
  final String region;
  final String short;
  final PlaceCategory category;
  final String? extract;
  final String? imageUrl;
  /// Название на языке приложения (из Википедии kk/en); null — русское [name].
  final String? localName;
  /// На каком языке пришло описание [extract]: ru, kk или en.
  final String extractLang;

  const Place({
    required this.id,
    required this.name,
    required this.wikiTitle,
    required this.region,
    required this.short,
    required this.category,
    this.extract,
    this.imageUrl,
    this.localName,
    this.extractLang = 'ru',
  });

  /// Название для экрана: на языке приложения, если нашлось.
  String get title => localName ?? name;

  /// Описание для экрана места: из Википедии, а если его нет — короткое своё.
  String get description => (extract != null && extract!.trim().isNotEmpty) ? extract!.trim() : short;

  Place copyWith({String? extract, String? imageUrl, String? localName, String? extractLang}) => Place(
        id: id,
        name: name,
        wikiTitle: wikiTitle,
        region: region,
        short: short,
        category: category,
        extract: extract ?? this.extract,
        imageUrl: imageUrl ?? this.imageUrl,
        localName: localName ?? this.localName,
        extractLang: extractLang ?? this.extractLang,
      );

  @override
  List<Object?> get props => [id, extract, imageUrl, localName, extractLang];
}
