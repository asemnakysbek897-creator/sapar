// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wiki_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WikiResponse _$WikiResponseFromJson(Map<String, dynamic> json) => WikiResponse(
  query: json['query'] == null
      ? null
      : WikiQuery.fromJson(json['query'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WikiResponseToJson(WikiResponse instance) =>
    <String, dynamic>{'query': instance.query};

WikiQuery _$WikiQueryFromJson(Map<String, dynamic> json) => WikiQuery(
  pages:
      (json['pages'] as List<dynamic>?)
          ?.map((e) => WikiPage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  normalized:
      (json['normalized'] as List<dynamic>?)
          ?.map((e) => WikiRename.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  redirects:
      (json['redirects'] as List<dynamic>?)
          ?.map((e) => WikiRename.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$WikiQueryToJson(WikiQuery instance) => <String, dynamic>{
  'pages': instance.pages,
  'normalized': instance.normalized,
  'redirects': instance.redirects,
};

WikiPage _$WikiPageFromJson(Map<String, dynamic> json) => WikiPage(
  title: json['title'] as String,
  extract: json['extract'] as String? ?? '',
  thumbnail: json['thumbnail'] == null
      ? null
      : WikiImage.fromJson(json['thumbnail'] as Map<String, dynamic>),
  langlinks:
      (json['langlinks'] as List<dynamic>?)
          ?.map((e) => WikiLangLink.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$WikiPageToJson(WikiPage instance) => <String, dynamic>{
  'title': instance.title,
  'extract': instance.extract,
  'thumbnail': instance.thumbnail,
  'langlinks': instance.langlinks,
};

WikiLangLink _$WikiLangLinkFromJson(Map<String, dynamic> json) =>
    WikiLangLink(lang: json['lang'] as String, title: json['title'] as String);

Map<String, dynamic> _$WikiLangLinkToJson(WikiLangLink instance) =>
    <String, dynamic>{'lang': instance.lang, 'title': instance.title};

WikiRename _$WikiRenameFromJson(Map<String, dynamic> json) =>
    WikiRename(from: json['from'] as String, to: json['to'] as String);

Map<String, dynamic> _$WikiRenameToJson(WikiRename instance) =>
    <String, dynamic>{'from': instance.from, 'to': instance.to};

WikiImage _$WikiImageFromJson(Map<String, dynamic> json) =>
    WikiImage(source: json['source'] as String);

Map<String, dynamic> _$WikiImageToJson(WikiImage instance) => <String, dynamic>{
  'source': instance.source,
};
