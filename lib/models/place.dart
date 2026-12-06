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

  const Place({
    required this.id,
    required this.name,
    required this.wikiTitle,
    required this.region,
    required this.short,
    required this.category,
    this.extract,
    this.imageUrl,
  });

  /// Описание для экрана места: из Википедии, а если его нет — короткое своё.
  String get description => (extract != null && extract!.trim().isNotEmpty) ? extract!.trim() : short;

  Place copyWith({String? extract, String? imageUrl}) => Place(
        id: id,
        name: name,
        wikiTitle: wikiTitle,
        region: region,
        short: short,
        category: category,
        extract: extract ?? this.extract,
        imageUrl: imageUrl ?? this.imageUrl,
      );

  @override
  List<Object?> get props => [id, extract, imageUrl];
}
