import 'branch.dart';

/// Гид. Имена вымышленные — приложение учебное (демо).
class Guide {
  final String name;
  final Branch branch;
  final int years;
  final Set<TourLanguage> languages;
  final String emoji;
  final String about;

  const Guide(this.name, this.branch, this.years, this.languages, this.emoji, this.about);

  String get languagesLabel => languages.map((l) => l.label).join(', ');

  static const all = [
    Guide('Ерлан', Branch.almaty, 8, {TourLanguage.kk, TourLanguage.ru, TourLanguage.en}, '🧔',
        'Горы Заилийского Алатау, походы'),
    Guide('Айгерим', Branch.almaty, 5, {TourLanguage.kk, TourLanguage.ru, TourLanguage.en}, '👩',
        'Каньоны и озёра, фотопрогулки'),
    Guide('Данияр', Branch.almaty, 11, {TourLanguage.kk, TourLanguage.ru}, '👨‍🦱', 'История Жетысу, наскальные рисунки'),
    Guide('Нурлан', Branch.astana, 9, {TourLanguage.kk, TourLanguage.ru}, '👨', 'Архитектура Астаны, Бурабай'),
    Guide('Сауле', Branch.astana, 6, {TourLanguage.kk, TourLanguage.ru, TourLanguage.en}, '👩‍🦱',
        'Природа Сарыарки, Баянаул'),
    Guide('Тимур', Branch.astana, 4, {TourLanguage.ru, TourLanguage.en}, '🧑', 'Экскурсии для иностранцев'),
    Guide('Мадина', Branch.shymkent, 7, {TourLanguage.kk, TourLanguage.ru, TourLanguage.en}, '👩‍🦰',
        'Шёлковый путь, Туркестан'),
    Guide('Бауыржан', Branch.shymkent, 12, {TourLanguage.kk, TourLanguage.ru}, '👴', 'Отрар и Сауран, легенды'),
    Guide('Жанар', Branch.shymkent, 5, {TourLanguage.kk, TourLanguage.en}, '👩', 'Горы Аксу-Жабаглы'),
  ];

  /// Гиды филиала, которые говорят на выбранном языке.
  static List<Guide> forBranch(Branch branch, TourLanguage language) =>
      all.where((g) => g.branch == branch && g.languages.contains(language)).toList();

  static Guide? byName(String name) {
    for (final g in all) {
      if (g.name == name) return g;
    }
    return null;
  }
}
