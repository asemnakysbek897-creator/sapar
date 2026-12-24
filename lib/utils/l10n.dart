import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../models/branch.dart';
import '../models/place.dart';
import '../models/tour_option.dart';

/// Короткий доступ к переводам: context.l10n.tabPlaces
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String get lang => Localizations.localeOf(this).languageCode;
}

/// Перевод категории места.
String categoryLabel(BuildContext context, PlaceCategory c) => switch (c) {
      PlaceCategory.nature => context.l10n.catNature,
      PlaceCategory.history => context.l10n.catHistory,
      PlaceCategory.city => context.l10n.catCity,
    };

/// Перевод формата тура.
String tourTitle(BuildContext context, TourOption t) => switch (t) {
      TourOption.excursion => context.l10n.tourExcursion,
      TourOption.dayTour => context.l10n.tourDay,
      TourOption.twoDays => context.l10n.tourTwoDays,
      TourOption.combo => context.l10n.tourCombo,
    };

/// Название города филиала на языке приложения.
String cityName(BuildContext context, Branch b) => switch (context.lang) {
      'en' => const {Branch.almaty: 'Almaty', Branch.astana: 'Astana', Branch.shymkent: 'Shymkent'}[b]!,
      _ => b.city,
    };

/// «из Алматы» / «Алматы қаласынан» / «from Almaty».
String fromCity(BuildContext context, Branch b) => switch (context.lang) {
      'kk' => '${b.city} қаласынан',
      'en' => 'from ${cityName(context, b)}',
      _ => 'из ${b.fromCity}',
    };

/// Дата на языке приложения: «20 декабря 2026 г.» / «2026 ж. 20 желтоқсан» / «December 20, 2026».
String localDate(BuildContext context, DateTime d) => DateFormat.yMMMMd(context.lang).format(d);

/// «из Алматы» → «Из Алматы».
String capitalize(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

/// Регион на языке приложения (в каталоге регионы хранятся по-русски).
String regionName(BuildContext context, String region) {
  const kk = {
    'Акмолинская область': 'Ақмола облысы', 'Алматинская область': 'Алматы облысы',
    'Алматы': 'Алматы', 'Астана': 'Астана', 'Жамбылская область': 'Жамбыл облысы',
    'Жетысуская область': 'Жетісу облысы', 'Карагандинская область': 'Қарағанды облысы',
    'Кызылординская область': 'Қызылорда облысы', 'Мангистауская область': 'Маңғыстау облысы',
    'Павлодарская область': 'Павлодар облысы', 'Туркестанская область': 'Түркістан облысы',
  };
  const en = {
    'Акмолинская область': 'Akmola Region', 'Алматинская область': 'Almaty Region',
    'Алматы': 'Almaty', 'Астана': 'Astana', 'Жамбылская область': 'Jambyl Region',
    'Жетысуская область': 'Jetisu Region', 'Карагандинская область': 'Karaganda Region',
    'Кызылординская область': 'Kyzylorda Region', 'Мангистауская область': 'Mangystau Region',
    'Павлодарская область': 'Pavlodar Region', 'Туркестанская область': 'Turkistan Region',
  };
  return switch (context.lang) {
    'kk' => kk[region] ?? region,
    'en' => en[region] ?? region,
    _ => region,
  };
}
