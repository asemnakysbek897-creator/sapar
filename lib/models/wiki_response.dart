import 'package:json_annotation/json_annotation.dart';

part 'wiki_response.g.dart';

/// Модели ответа API Википедии (action=query, formatversion=2).
/// Код fromJson/toJson генерирует json_serializable: dart run build_runner build.
@JsonSerializable()
class WikiResponse {
  final WikiQuery? query;

  WikiResponse({this.query});

  factory WikiResponse.fromJson(Map<String, dynamic> json) => _$WikiResponseFromJson(json);
  Map<String, dynamic> toJson() => _$WikiResponseToJson(this);
}

@JsonSerializable()
class WikiQuery {
  @JsonKey(defaultValue: <WikiPage>[])
  final List<WikiPage> pages;
  @JsonKey(defaultValue: <WikiRename>[])
  final List<WikiRename> normalized;
  @JsonKey(defaultValue: <WikiRename>[])
  final List<WikiRename> redirects;

  WikiQuery({required this.pages, required this.normalized, required this.redirects});

  factory WikiQuery.fromJson(Map<String, dynamic> json) => _$WikiQueryFromJson(json);
  Map<String, dynamic> toJson() => _$WikiQueryToJson(this);
}

@JsonSerializable()
class WikiPage {
  final String title;
  @JsonKey(defaultValue: '')
  final String extract;
  final WikiImage? thumbnail;
  /// Ссылки на эту же статью в Википедии на других языках (kk, en).
  @JsonKey(defaultValue: <WikiLangLink>[])
  final List<WikiLangLink> langlinks;

  WikiPage({required this.title, required this.extract, this.thumbnail, this.langlinks = const []});

  factory WikiPage.fromJson(Map<String, dynamic> json) => _$WikiPageFromJson(json);
  Map<String, dynamic> toJson() => _$WikiPageToJson(this);
}

/// Статья на другом языке: {lang: kk, title: Балқаш}.
@JsonSerializable()
class WikiLangLink {
  final String lang;
  final String title;

  WikiLangLink({required this.lang, required this.title});

  factory WikiLangLink.fromJson(Map<String, dynamic> json) => _$WikiLangLinkFromJson(json);
  Map<String, dynamic> toJson() => _$WikiLangLinkToJson(this);
}

/// Переименование заголовка: from → to (нормализация или редирект).
@JsonSerializable()
class WikiRename {
  final String from;
  final String to;

  WikiRename({required this.from, required this.to});

  factory WikiRename.fromJson(Map<String, dynamic> json) => _$WikiRenameFromJson(json);
  Map<String, dynamic> toJson() => _$WikiRenameToJson(this);
}

@JsonSerializable()
class WikiImage {
  final String source;

  WikiImage({required this.source});

  factory WikiImage.fromJson(Map<String, dynamic> json) => _$WikiImageFromJson(json);
  Map<String, dynamic> toJson() => _$WikiImageToJson(this);
}
