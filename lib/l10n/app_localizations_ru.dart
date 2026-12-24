// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Сапар';

  @override
  String get tabPlaces => 'Места';

  @override
  String get tabTrips => 'Поездки';

  @override
  String get tabFavorites => 'Избранное';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get logoutQuestion => 'Выйти из аккаунта?';

  @override
  String get cancel => 'Отмена';

  @override
  String get logout => 'Выйти';

  @override
  String get traveler => 'Путешественник';

  @override
  String get themeTitle => 'Тема оформления';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeAuto => 'Авто';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get languageTitle => 'Язык приложения';

  @override
  String get logoutButton => 'Выйти из аккаунта';

  @override
  String get enterEmailToReset => 'Введите email, чтобы восстановить пароль';

  @override
  String get welcomeBack => 'С возвращением!';

  @override
  String get loginSubtitle => 'Войдите, чтобы продолжить путешествие';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get signIn => 'Войти';

  @override
  String get noAccount => 'Нет аккаунта?';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get registration => 'Регистрация';

  @override
  String get registerSubtitle => 'Создайте аккаунт за минуту';

  @override
  String get nameLabel => 'Имя';

  @override
  String get repeatPassword => 'Повторите пароль';

  @override
  String get passwordsDontMatch => 'Пароли не совпадают';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get onb1Title => 'Открывайте Казахстан';

  @override
  String get onb1Text =>
      'Чарын, Кольсай, Бурабай, Туркестан — лучшие места страны в одном приложении.';

  @override
  String get onb2Title => 'Выбирайте по отзывам';

  @override
  String get onb2Text =>
      'Оценки и отзывы путешественников подскажут, куда стоит поехать.';

  @override
  String get onb3Title => 'Бронируйте туры';

  @override
  String get onb3Text =>
      'Туры с гидом из Алматы, Астаны и Шымкента на казахском, русском или английском.';

  @override
  String get skip => 'Пропустить';

  @override
  String get start => 'Начать';

  @override
  String get next => 'Далее';

  @override
  String get splashSubtitle => 'Қазақстан бойынша саяхат';

  @override
  String noPhotosError(String error) {
    return '$error. Показаны места без фото';
  }

  @override
  String get popular => 'Популярное';

  @override
  String get combos => 'Комбо-туры · несколько мест за раз';

  @override
  String allPlaces(int count) {
    return 'Все места · $count';
  }

  @override
  String get nothingFound => 'Ничего не нашлось';

  @override
  String get nothingFoundHint => 'Попробуйте другое название или категорию';

  @override
  String get goodMorning => 'Қайырлы таң! ☀️';

  @override
  String get goodDay => 'Қайырлы күн! 👋';

  @override
  String get goodEvening => 'Қайырлы кеш! 🌙';

  @override
  String get whereToGo => 'Куда поедем\nпо Казахстану?';

  @override
  String get searchHint => 'Найти место или регион';

  @override
  String get all => '🇰🇿 Все';

  @override
  String get catNature => 'Природа';

  @override
  String get catHistory => 'История';

  @override
  String get catCity => 'Города';

  @override
  String get placeNotFound => 'Место не найдено';

  @override
  String get backToList => 'Вернитесь к списку';

  @override
  String get bookTrip => 'Забронировать поездку';

  @override
  String get region => 'Регион';

  @override
  String get category => 'Категория';

  @override
  String get aboutPlace => 'О месте';

  @override
  String get wikiSource => 'Описание и фото: Википедия';

  @override
  String get descriptionInRussian => '';

  @override
  String get toursAndPrices => 'Туры и цены';

  @override
  String pricesNote(String city) {
    return 'Цены из ближайшего филиала ($city). Из других городов цена другая — она зависит от дороги. Питание, гид и транспорт включены.';
  }

  @override
  String get perPerson => 'за чел.';

  @override
  String get tourExcursion => 'Экскурсия с гидом';

  @override
  String get tourDay => 'Тур на один день';

  @override
  String get tourTwoDays => 'Тур на 2 дня';

  @override
  String get tourCombo => 'Комбо-тур';

  @override
  String get wantToVisit => 'Хочу посетить';

  @override
  String get emptyFavTitle => 'Пока пусто';

  @override
  String get emptyFavText =>
      'Нажмите на сердечко у места, и оно появится здесь';

  @override
  String get seePlaces => 'Смотреть места';

  @override
  String favHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мест',
      few: '$count места',
      one: '$count место',
    );
    return '$_temp0 в планах · свайп влево — убрать';
  }

  @override
  String fromPrice(String price) {
    return 'от $price';
  }

  @override
  String get myTrips => 'Мои поездки';

  @override
  String get noTrips => 'Пока нет поездок';

  @override
  String get noTripsText =>
      'Выберите место, забронируйте тур, и он появится здесь';

  @override
  String get choosePlace => 'Выбрать место';

  @override
  String people(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человек',
      few: '$count человека',
      one: '$count человек',
    );
    return '$_temp0';
  }

  @override
  String tripDateLine(String date, String time, String people) {
    return '$date, выезд в $time · $people';
  }

  @override
  String get paid => '✅ Оплачено';

  @override
  String guideCode(String guide, String code) {
    return 'Гид $guide · код $code';
  }

  @override
  String get cancelBookingQuestion => 'Отменить бронь?';

  @override
  String get no => 'Нет';

  @override
  String get cancelConfirm => 'Отменить';

  @override
  String get editMenu => '✏️ Изменить';

  @override
  String get cancelMenu => '🗑️ Отменить бронь';

  @override
  String get editTrip => 'Изменить поездку';

  @override
  String newTotal(String sum) {
    return 'Новая сумма: $sum';
  }

  @override
  String get save => 'Сохранить';

  @override
  String get noRatings => 'Пока нет оценок';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оценок',
      few: '$count оценки',
      one: '$count оценка',
    );
    return '$_temp0';
  }

  @override
  String get reviews => 'Отзывы';

  @override
  String get leaveReview => 'Оставить';

  @override
  String get noReviews =>
      'Пока нет отзывов. Будьте первым, кто расскажет об этом месте!';

  @override
  String get deleteMyReview => 'Удалить мой отзыв';

  @override
  String get yourReview => 'Ваш отзыв';

  @override
  String get reviewHint => 'Что понравилось? Что посоветуете?';

  @override
  String get sending => 'Отправляем…';

  @override
  String get publish => 'Опубликовать';

  @override
  String get popularBadge => '⭐ Популярное';

  @override
  String get addFavorite => 'В избранное';

  @override
  String get removeFavorite => 'Убрать из избранного';

  @override
  String get addedFavorite => 'Добавлено в избранное ❤️';

  @override
  String get removedFavorite => 'Убрано из избранного';

  @override
  String comboBadge(int days, int places) {
    return '$days дн. · $places мест';
  }

  @override
  String get password => 'Пароль';
}
