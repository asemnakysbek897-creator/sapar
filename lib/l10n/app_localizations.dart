import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('kk'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сапар'**
  String get appTitle;

  /// No description provided for @tabPlaces.
  ///
  /// In ru, this message translates to:
  /// **'Места'**
  String get tabPlaces;

  /// No description provided for @tabTrips.
  ///
  /// In ru, this message translates to:
  /// **'Поездки'**
  String get tabTrips;

  /// No description provided for @tabFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Избранное'**
  String get tabFavorites;

  /// No description provided for @tabProfile.
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get tabProfile;

  /// No description provided for @logoutQuestion.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта?'**
  String get logoutQuestion;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @logout.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get logout;

  /// No description provided for @traveler.
  ///
  /// In ru, this message translates to:
  /// **'Путешественник'**
  String get traveler;

  /// No description provided for @themeTitle.
  ///
  /// In ru, this message translates to:
  /// **'Тема оформления'**
  String get themeTitle;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeAuto.
  ///
  /// In ru, this message translates to:
  /// **'Авто'**
  String get themeAuto;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @languageTitle.
  ///
  /// In ru, this message translates to:
  /// **'Язык приложения'**
  String get languageTitle;

  /// No description provided for @logoutButton.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта'**
  String get logoutButton;

  /// No description provided for @enterEmailToReset.
  ///
  /// In ru, this message translates to:
  /// **'Введите email, чтобы восстановить пароль'**
  String get enterEmailToReset;

  /// No description provided for @welcomeBack.
  ///
  /// In ru, this message translates to:
  /// **'С возвращением!'**
  String get welcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Войдите, чтобы продолжить путешествие'**
  String get loginSubtitle;

  /// No description provided for @forgotPassword.
  ///
  /// In ru, this message translates to:
  /// **'Забыли пароль?'**
  String get forgotPassword;

  /// No description provided for @signIn.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get signIn;

  /// No description provided for @noAccount.
  ///
  /// In ru, this message translates to:
  /// **'Нет аккаунта?'**
  String get noAccount;

  /// No description provided for @signUp.
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрироваться'**
  String get signUp;

  /// No description provided for @registration.
  ///
  /// In ru, this message translates to:
  /// **'Регистрация'**
  String get registration;

  /// No description provided for @registerSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Создайте аккаунт за минуту'**
  String get registerSubtitle;

  /// No description provided for @nameLabel.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get nameLabel;

  /// No description provided for @repeatPassword.
  ///
  /// In ru, this message translates to:
  /// **'Повторите пароль'**
  String get repeatPassword;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get passwordsDontMatch;

  /// No description provided for @createAccount.
  ///
  /// In ru, this message translates to:
  /// **'Создать аккаунт'**
  String get createAccount;

  /// No description provided for @onb1Title.
  ///
  /// In ru, this message translates to:
  /// **'Открывайте Казахстан'**
  String get onb1Title;

  /// No description provided for @onb1Text.
  ///
  /// In ru, this message translates to:
  /// **'Чарын, Кольсай, Бурабай, Туркестан — лучшие места страны в одном приложении.'**
  String get onb1Text;

  /// No description provided for @onb2Title.
  ///
  /// In ru, this message translates to:
  /// **'Выбирайте по отзывам'**
  String get onb2Title;

  /// No description provided for @onb2Text.
  ///
  /// In ru, this message translates to:
  /// **'Оценки и отзывы путешественников подскажут, куда стоит поехать.'**
  String get onb2Text;

  /// No description provided for @onb3Title.
  ///
  /// In ru, this message translates to:
  /// **'Бронируйте туры'**
  String get onb3Title;

  /// No description provided for @onb3Text.
  ///
  /// In ru, this message translates to:
  /// **'Туры с гидом из Алматы, Астаны и Шымкента на казахском, русском или английском.'**
  String get onb3Text;

  /// No description provided for @skip.
  ///
  /// In ru, this message translates to:
  /// **'Пропустить'**
  String get skip;

  /// No description provided for @start.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get start;

  /// No description provided for @next.
  ///
  /// In ru, this message translates to:
  /// **'Далее'**
  String get next;

  /// No description provided for @splashSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Қазақстан бойынша саяхат'**
  String get splashSubtitle;

  /// No description provided for @noPhotosError.
  ///
  /// In ru, this message translates to:
  /// **'{error}. Показаны места без фото'**
  String noPhotosError(String error);

  /// No description provided for @popular.
  ///
  /// In ru, this message translates to:
  /// **'Популярное'**
  String get popular;

  /// No description provided for @combos.
  ///
  /// In ru, this message translates to:
  /// **'Комбо-туры · несколько мест за раз'**
  String get combos;

  /// No description provided for @allPlaces.
  ///
  /// In ru, this message translates to:
  /// **'Все места · {count}'**
  String allPlaces(int count);

  /// No description provided for @nothingFound.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не нашлось'**
  String get nothingFound;

  /// No description provided for @nothingFoundHint.
  ///
  /// In ru, this message translates to:
  /// **'Попробуйте другое название или категорию'**
  String get nothingFoundHint;

  /// No description provided for @goodMorning.
  ///
  /// In ru, this message translates to:
  /// **'Қайырлы таң! ☀️'**
  String get goodMorning;

  /// No description provided for @goodDay.
  ///
  /// In ru, this message translates to:
  /// **'Қайырлы күн! 👋'**
  String get goodDay;

  /// No description provided for @goodEvening.
  ///
  /// In ru, this message translates to:
  /// **'Қайырлы кеш! 🌙'**
  String get goodEvening;

  /// No description provided for @whereToGo.
  ///
  /// In ru, this message translates to:
  /// **'Куда поедем\nпо Казахстану?'**
  String get whereToGo;

  /// No description provided for @searchHint.
  ///
  /// In ru, this message translates to:
  /// **'Найти место или регион'**
  String get searchHint;

  /// No description provided for @all.
  ///
  /// In ru, this message translates to:
  /// **'🇰🇿 Все'**
  String get all;

  /// No description provided for @catNature.
  ///
  /// In ru, this message translates to:
  /// **'Природа'**
  String get catNature;

  /// No description provided for @catHistory.
  ///
  /// In ru, this message translates to:
  /// **'История'**
  String get catHistory;

  /// No description provided for @catCity.
  ///
  /// In ru, this message translates to:
  /// **'Города'**
  String get catCity;

  /// No description provided for @placeNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Место не найдено'**
  String get placeNotFound;

  /// No description provided for @backToList.
  ///
  /// In ru, this message translates to:
  /// **'Вернитесь к списку'**
  String get backToList;

  /// No description provided for @bookTrip.
  ///
  /// In ru, this message translates to:
  /// **'Забронировать поездку'**
  String get bookTrip;

  /// No description provided for @region.
  ///
  /// In ru, this message translates to:
  /// **'Регион'**
  String get region;

  /// No description provided for @category.
  ///
  /// In ru, this message translates to:
  /// **'Категория'**
  String get category;

  /// No description provided for @aboutPlace.
  ///
  /// In ru, this message translates to:
  /// **'О месте'**
  String get aboutPlace;

  /// No description provided for @wikiSource.
  ///
  /// In ru, this message translates to:
  /// **'Описание и фото: Википедия'**
  String get wikiSource;

  /// No description provided for @descriptionInRussian.
  ///
  /// In ru, this message translates to:
  /// **''**
  String get descriptionInRussian;

  /// No description provided for @toursAndPrices.
  ///
  /// In ru, this message translates to:
  /// **'Туры и цены'**
  String get toursAndPrices;

  /// No description provided for @pricesNote.
  ///
  /// In ru, this message translates to:
  /// **'Цены из ближайшего филиала ({city}). Из других городов цена другая — она зависит от дороги. Питание, гид и транспорт включены.'**
  String pricesNote(String city);

  /// No description provided for @perPerson.
  ///
  /// In ru, this message translates to:
  /// **'за чел.'**
  String get perPerson;

  /// No description provided for @tourExcursion.
  ///
  /// In ru, this message translates to:
  /// **'Экскурсия с гидом'**
  String get tourExcursion;

  /// No description provided for @tourDay.
  ///
  /// In ru, this message translates to:
  /// **'Тур на один день'**
  String get tourDay;

  /// No description provided for @tourTwoDays.
  ///
  /// In ru, this message translates to:
  /// **'Тур на 2 дня'**
  String get tourTwoDays;

  /// No description provided for @tourCombo.
  ///
  /// In ru, this message translates to:
  /// **'Комбо-тур'**
  String get tourCombo;

  /// No description provided for @wantToVisit.
  ///
  /// In ru, this message translates to:
  /// **'Хочу посетить'**
  String get wantToVisit;

  /// No description provided for @emptyFavTitle.
  ///
  /// In ru, this message translates to:
  /// **'Пока пусто'**
  String get emptyFavTitle;

  /// No description provided for @emptyFavText.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите на сердечко у места, и оно появится здесь'**
  String get emptyFavText;

  /// No description provided for @seePlaces.
  ///
  /// In ru, this message translates to:
  /// **'Смотреть места'**
  String get seePlaces;

  /// No description provided for @favHeader.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} место} few{{count} места} other{{count} мест}} в планах · свайп влево — убрать'**
  String favHeader(int count);

  /// No description provided for @fromPrice.
  ///
  /// In ru, this message translates to:
  /// **'от {price}'**
  String fromPrice(String price);

  /// No description provided for @myTrips.
  ///
  /// In ru, this message translates to:
  /// **'Мои поездки'**
  String get myTrips;

  /// No description provided for @noTrips.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет поездок'**
  String get noTrips;

  /// No description provided for @noTripsText.
  ///
  /// In ru, this message translates to:
  /// **'Выберите место, забронируйте тур, и он появится здесь'**
  String get noTripsText;

  /// No description provided for @choosePlace.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать место'**
  String get choosePlace;

  /// No description provided for @people.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} человек} few{{count} человека} other{{count} человек}}'**
  String people(int count);

  /// No description provided for @tripDateLine.
  ///
  /// In ru, this message translates to:
  /// **'{date}, выезд в {time} · {people}'**
  String tripDateLine(String date, String time, String people);

  /// No description provided for @paid.
  ///
  /// In ru, this message translates to:
  /// **'✅ Оплачено'**
  String get paid;

  /// No description provided for @guideCode.
  ///
  /// In ru, this message translates to:
  /// **'Гид {guide} · код {code}'**
  String guideCode(String guide, String code);

  /// No description provided for @cancelBookingQuestion.
  ///
  /// In ru, this message translates to:
  /// **'Отменить бронь?'**
  String get cancelBookingQuestion;

  /// No description provided for @no.
  ///
  /// In ru, this message translates to:
  /// **'Нет'**
  String get no;

  /// No description provided for @cancelConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get cancelConfirm;

  /// No description provided for @editMenu.
  ///
  /// In ru, this message translates to:
  /// **'✏️ Изменить'**
  String get editMenu;

  /// No description provided for @cancelMenu.
  ///
  /// In ru, this message translates to:
  /// **'🗑️ Отменить бронь'**
  String get cancelMenu;

  /// No description provided for @editTrip.
  ///
  /// In ru, this message translates to:
  /// **'Изменить поездку'**
  String get editTrip;

  /// No description provided for @newTotal.
  ///
  /// In ru, this message translates to:
  /// **'Новая сумма: {sum}'**
  String newTotal(String sum);

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @noRatings.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет оценок'**
  String get noRatings;

  /// No description provided for @ratingsCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} оценка} few{{count} оценки} other{{count} оценок}}'**
  String ratingsCount(int count);

  /// No description provided for @reviews.
  ///
  /// In ru, this message translates to:
  /// **'Отзывы'**
  String get reviews;

  /// No description provided for @leaveReview.
  ///
  /// In ru, this message translates to:
  /// **'Оставить'**
  String get leaveReview;

  /// No description provided for @noReviews.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет отзывов. Будьте первым, кто расскажет об этом месте!'**
  String get noReviews;

  /// No description provided for @deleteMyReview.
  ///
  /// In ru, this message translates to:
  /// **'Удалить мой отзыв'**
  String get deleteMyReview;

  /// No description provided for @yourReview.
  ///
  /// In ru, this message translates to:
  /// **'Ваш отзыв'**
  String get yourReview;

  /// No description provided for @reviewHint.
  ///
  /// In ru, this message translates to:
  /// **'Что понравилось? Что посоветуете?'**
  String get reviewHint;

  /// No description provided for @sending.
  ///
  /// In ru, this message translates to:
  /// **'Отправляем…'**
  String get sending;

  /// No description provided for @publish.
  ///
  /// In ru, this message translates to:
  /// **'Опубликовать'**
  String get publish;

  /// No description provided for @popularBadge.
  ///
  /// In ru, this message translates to:
  /// **'⭐ Популярное'**
  String get popularBadge;

  /// No description provided for @addFavorite.
  ///
  /// In ru, this message translates to:
  /// **'В избранное'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Убрать из избранного'**
  String get removeFavorite;

  /// No description provided for @addedFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Добавлено в избранное ❤️'**
  String get addedFavorite;

  /// No description provided for @removedFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Убрано из избранного'**
  String get removedFavorite;

  /// No description provided for @comboBadge.
  ///
  /// In ru, this message translates to:
  /// **'{days} дн. · {places} мест'**
  String comboBadge(int days, int places);

  /// No description provided for @password.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get password;

  /// No description provided for @tripDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата поездки'**
  String get tripDate;

  /// No description provided for @chooseDate.
  ///
  /// In ru, this message translates to:
  /// **'Выберите дату поездки'**
  String get chooseDate;

  /// No description provided for @noSeatsChooseOther.
  ///
  /// In ru, this message translates to:
  /// **'На эту дату мест нет, выберите другую'**
  String get noSeatsChooseOther;

  /// No description provided for @chooseGuide.
  ///
  /// In ru, this message translates to:
  /// **'Выберите гида'**
  String get chooseGuide;

  /// No description provided for @booking.
  ///
  /// In ru, this message translates to:
  /// **'Бронирование'**
  String get booking;

  /// No description provided for @whereFrom.
  ///
  /// In ru, this message translates to:
  /// **'Откуда едем'**
  String get whereFrom;

  /// No description provided for @meetingPoint.
  ///
  /// In ru, this message translates to:
  /// **'📍 Сбор: {place}'**
  String meetingPoint(Object place);

  /// No description provided for @onTheWay.
  ///
  /// In ru, this message translates to:
  /// **'🚌 В пути до места: {time}'**
  String onTheWay(Object time);

  /// No description provided for @tourFormat.
  ///
  /// In ru, this message translates to:
  /// **'Формат поездки'**
  String get tourFormat;

  /// No description provided for @tooFar.
  ///
  /// In ru, this message translates to:
  /// **'Далеко {from}, выберите тур на 2 дня'**
  String tooFar(Object from);

  /// No description provided for @dateAndSeats.
  ///
  /// In ru, this message translates to:
  /// **'Дата и свободные места'**
  String get dateAndSeats;

  /// No description provided for @otherDate.
  ///
  /// In ru, this message translates to:
  /// **'Другая дата в календаре'**
  String get otherDate;

  /// No description provided for @selectedDate.
  ///
  /// In ru, this message translates to:
  /// **'Выбрано: {date}'**
  String selectedDate(Object date);

  /// No description provided for @departureTime.
  ///
  /// In ru, this message translates to:
  /// **'Время выезда'**
  String get departureTime;

  /// No description provided for @excursionLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык экскурсии'**
  String get excursionLanguage;

  /// No description provided for @guide.
  ///
  /// In ru, this message translates to:
  /// **'Гид'**
  String get guide;

  /// No description provided for @noGuideLang.
  ///
  /// In ru, this message translates to:
  /// **'В филиале {city} нет гида на этом языке'**
  String noGuideLang(Object city);

  /// No description provided for @guideExperience.
  ///
  /// In ru, this message translates to:
  /// **'Опыт {years} лет · {langs}'**
  String guideExperience(Object years, Object langs);

  /// No description provided for @guidesFictional.
  ///
  /// In ru, this message translates to:
  /// **'Имена гидов вымышленные: приложение учебное.'**
  String get guidesFictional;

  /// No description provided for @mealsIncluded.
  ///
  /// In ru, this message translates to:
  /// **'Питание · включено в цену'**
  String get mealsIncluded;

  /// No description provided for @whatAwaits.
  ///
  /// In ru, this message translates to:
  /// **'Что вас ждёт'**
  String get whatAwaits;

  /// No description provided for @timeApprox.
  ///
  /// In ru, this message translates to:
  /// **'Время примерное, зависит от дороги и погоды.'**
  String get timeApprox;

  /// No description provided for @howMany.
  ///
  /// In ru, this message translates to:
  /// **'Сколько человек'**
  String get howMany;

  /// No description provided for @pricePerPersonShort.
  ///
  /// In ru, this message translates to:
  /// **'{price} / чел.'**
  String pricePerPersonShort(Object price);

  /// No description provided for @quantity.
  ///
  /// In ru, this message translates to:
  /// **'Количество'**
  String get quantity;

  /// No description provided for @includedItems.
  ///
  /// In ru, this message translates to:
  /// **'Питание, гид, транспорт'**
  String get includedItems;

  /// No description provided for @included.
  ///
  /// In ru, this message translates to:
  /// **'включено'**
  String get included;

  /// No description provided for @total.
  ///
  /// In ru, this message translates to:
  /// **'Итого'**
  String get total;

  /// No description provided for @pricesDemo.
  ///
  /// In ru, this message translates to:
  /// **'Цены условные, приложение учебное.'**
  String get pricesDemo;

  /// No description provided for @goToPayment.
  ///
  /// In ru, this message translates to:
  /// **'Перейти к оплате · {sum}'**
  String goToPayment(Object sum);

  /// No description provided for @bookingLost.
  ///
  /// In ru, this message translates to:
  /// **'Бронь потерялась'**
  String get bookingLost;

  /// No description provided for @bookingLostText.
  ///
  /// In ru, this message translates to:
  /// **'Вернитесь и выберите поездку снова'**
  String get bookingLostText;

  /// No description provided for @paymentFailed.
  ///
  /// In ru, this message translates to:
  /// **'Оплата не прошла'**
  String get paymentFailed;

  /// No description provided for @payment.
  ///
  /// In ru, this message translates to:
  /// **'Оплата'**
  String get payment;

  /// No description provided for @demoPaymentNote.
  ///
  /// In ru, this message translates to:
  /// **'Демо-оплата: деньги не списываются, номер карты никуда не отправляется. Тестовая карта: 4242 4242 4242 4242, любой будущий срок и любой CVV.'**
  String get demoPaymentNote;

  /// No description provided for @cardNumber.
  ///
  /// In ru, this message translates to:
  /// **'Номер карты'**
  String get cardNumber;

  /// No description provided for @cardHolder.
  ///
  /// In ru, this message translates to:
  /// **'Имя на карте'**
  String get cardHolder;

  /// No description provided for @expiryHint.
  ///
  /// In ru, this message translates to:
  /// **'ММ/ГГ'**
  String get expiryHint;

  /// No description provided for @bankChecking.
  ///
  /// In ru, this message translates to:
  /// **'Банк проверяет оплату…'**
  String get bankChecking;

  /// No description provided for @payAmount.
  ///
  /// In ru, this message translates to:
  /// **'Оплатить {sum}'**
  String payAmount(Object sum);

  /// No description provided for @cardHolderPlaceholder.
  ///
  /// In ru, this message translates to:
  /// **'ИМЯ ФАМИЛИЯ'**
  String get cardHolderPlaceholder;

  /// No description provided for @paymentConfirmed.
  ///
  /// In ru, this message translates to:
  /// **'Оплата подтверждена!'**
  String get paymentConfirmed;

  /// No description provided for @savedToTrips.
  ///
  /// In ru, this message translates to:
  /// **'Бронь сохранена в «Мои поездки»'**
  String get savedToTrips;

  /// No description provided for @bookingCode.
  ///
  /// In ru, this message translates to:
  /// **'Код брони'**
  String get bookingCode;

  /// No description provided for @paidWithCard.
  ///
  /// In ru, this message translates to:
  /// **'{sum} · карта •••• {last4}'**
  String paidWithCard(Object sum, Object last4);

  /// No description provided for @guideName.
  ///
  /// In ru, this message translates to:
  /// **'Гид: {name}'**
  String guideName(Object name);

  /// No description provided for @toPlaces.
  ///
  /// In ru, this message translates to:
  /// **'К местам'**
  String get toPlaces;

  /// No description provided for @tourNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Тур не найден'**
  String get tourNotFound;

  /// No description provided for @comboSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'{days} дня · {places} мест · старт {from}'**
  String comboSubtitle(Object days, Object places, Object from);

  /// No description provided for @mealsIncludedShort.
  ///
  /// In ru, this message translates to:
  /// **'Питание · включено'**
  String get mealsIncludedShort;

  /// No description provided for @pricePerPersonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Цена за человека'**
  String get pricePerPersonTitle;

  /// No description provided for @ifInCity.
  ///
  /// In ru, this message translates to:
  /// **'Если вы в городе {city}'**
  String ifInCity(Object city);

  /// No description provided for @noTravelToStart.
  ///
  /// In ru, this message translates to:
  /// **'Без дороги до старта'**
  String get noTravelToStart;

  /// No description provided for @plusTrain.
  ///
  /// In ru, this message translates to:
  /// **'+ поезд туда и обратно'**
  String get plusTrain;

  /// No description provided for @comboIncludedNote.
  ///
  /// In ru, this message translates to:
  /// **'Гостиницы, автобус, гид и питание включены. Цены условные, приложение учебное.'**
  String get comboIncludedNote;

  /// No description provided for @bookFrom.
  ///
  /// In ru, this message translates to:
  /// **'Забронировать · от {price}'**
  String bookFrom(Object price);

  /// No description provided for @chooseStartDate.
  ///
  /// In ru, this message translates to:
  /// **'Выберите дату начала тура'**
  String get chooseStartDate;

  /// No description provided for @noSeats.
  ///
  /// In ru, this message translates to:
  /// **'На эту дату мест нет'**
  String get noSeats;

  /// No description provided for @comboInfo.
  ///
  /// In ru, this message translates to:
  /// **'{days} дня · {places} мест · гостиницы и питание включены'**
  String comboInfo(Object days, Object places);

  /// No description provided for @whereAreYouFrom.
  ///
  /// In ru, this message translates to:
  /// **'Откуда вы'**
  String get whereAreYouFrom;

  /// No description provided for @trainIncluded.
  ///
  /// In ru, this message translates to:
  /// **'🚆 Поезд {from} в {city} и обратно включён (+{price}). Встретим на вокзале.'**
  String trainIncluded(Object from, Object city, Object price);

  /// No description provided for @tourDates.
  ///
  /// In ru, this message translates to:
  /// **'Тур: {start} — {end}'**
  String tourDates(Object start, Object end);

  /// No description provided for @startDateAndSeats.
  ///
  /// In ru, this message translates to:
  /// **'Дата начала и свободные места'**
  String get startDateAndSeats;

  /// No description provided for @totalFor.
  ///
  /// In ru, this message translates to:
  /// **'Итого за {people}'**
  String totalFor(Object people);

  /// No description provided for @noSeatsLeft.
  ///
  /// In ru, this message translates to:
  /// **'Мест нет 😔'**
  String get noSeatsLeft;

  /// No description provided for @seatsFree.
  ///
  /// In ru, this message translates to:
  /// **'Свободно {left} из {total} мест в группе'**
  String seatsFree(Object left, Object total);

  /// No description provided for @seatsShort.
  ///
  /// In ru, this message translates to:
  /// **'{n} мест'**
  String seatsShort(Object n);

  /// No description provided for @none.
  ///
  /// In ru, this message translates to:
  /// **'нет'**
  String get none;

  /// No description provided for @open.
  ///
  /// In ru, this message translates to:
  /// **'Открыть'**
  String get open;

  /// No description provided for @notifications.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notifications;

  /// No description provided for @notifOn.
  ///
  /// In ru, this message translates to:
  /// **'Включены: акции и новые туры придут сюда'**
  String get notifOn;

  /// No description provided for @notifOff.
  ///
  /// In ru, this message translates to:
  /// **'Выключены или недоступны на этом устройстве'**
  String get notifOff;

  /// No description provided for @copyToken.
  ///
  /// In ru, this message translates to:
  /// **'Скопировать токен'**
  String get copyToken;

  /// No description provided for @tokenCopied.
  ///
  /// In ru, this message translates to:
  /// **'Токен скопирован'**
  String get tokenCopied;

  /// No description provided for @progMeetGuide.
  ///
  /// In ru, this message translates to:
  /// **'Встреча с гидом: {name}'**
  String progMeetGuide(Object name);

  /// No description provided for @progWalkMain.
  ///
  /// In ru, this message translates to:
  /// **'Прогулка по главным точкам с рассказом гида'**
  String get progWalkMain;

  /// No description provided for @progPhotoFree.
  ///
  /// In ru, this message translates to:
  /// **'Фотостоп и свободное время'**
  String get progPhotoFree;

  /// No description provided for @progTeaStories.
  ///
  /// In ru, this message translates to:
  /// **'Чай с баурсаками и истории о месте'**
  String get progTeaStories;

  /// No description provided for @progEndExcursion.
  ///
  /// In ru, this message translates to:
  /// **'Окончание экскурсии'**
  String get progEndExcursion;

  /// No description provided for @progGatherDepart.
  ///
  /// In ru, this message translates to:
  /// **'Сбор группы и выезд {from}'**
  String progGatherDepart(Object from);

  /// No description provided for @progArrive.
  ///
  /// In ru, this message translates to:
  /// **'Прибытие: {name}'**
  String progArrive(Object name);

  /// No description provided for @progArriveCheckin.
  ///
  /// In ru, this message translates to:
  /// **'Прибытие: {name}, заселение'**
  String progArriveCheckin(Object name);

  /// No description provided for @progWalkGuide.
  ///
  /// In ru, this message translates to:
  /// **'Прогулка с гидом'**
  String get progWalkGuide;

  /// No description provided for @progLunchBesh.
  ///
  /// In ru, this message translates to:
  /// **'Обед: бешбармак или плов'**
  String get progLunchBesh;

  /// No description provided for @progFreePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Свободное время и фото'**
  String get progFreePhoto;

  /// No description provided for @progDepartBack.
  ///
  /// In ru, this message translates to:
  /// **'Выезд обратно'**
  String get progDepartBack;

  /// No description provided for @progDepartBackNight.
  ///
  /// In ru, this message translates to:
  /// **'Выезд обратно, ночь в пути'**
  String get progDepartBackNight;

  /// No description provided for @progReturnTo.
  ///
  /// In ru, this message translates to:
  /// **'Возвращение в {city}'**
  String progReturnTo(Object city);

  /// No description provided for @progNightDepart.
  ///
  /// In ru, this message translates to:
  /// **'Выезд {from}, ночь в пути ({hours})'**
  String progNightDepart(Object from, Object hours);

  /// No description provided for @progBreakfast.
  ///
  /// In ru, this message translates to:
  /// **'Завтрак'**
  String get progBreakfast;

  /// No description provided for @progLunch.
  ///
  /// In ru, this message translates to:
  /// **'Обед'**
  String get progLunch;

  /// No description provided for @progCampfire.
  ///
  /// In ru, this message translates to:
  /// **'Ужин у костра: шашлык и лепёшки'**
  String get progCampfire;

  /// No description provided for @progMorningWalk.
  ///
  /// In ru, this message translates to:
  /// **'Утренняя прогулка и фото'**
  String get progMorningWalk;

  /// No description provided for @progEve.
  ///
  /// In ru, this message translates to:
  /// **'Накануне'**
  String get progEve;

  /// No description provided for @progDay.
  ///
  /// In ru, this message translates to:
  /// **'День {n}'**
  String progDay(Object n);

  /// No description provided for @hoursLess.
  ///
  /// In ru, this message translates to:
  /// **'меньше часа'**
  String get hoursLess;

  /// No description provided for @hoursApprox.
  ///
  /// In ru, this message translates to:
  /// **'≈ {h} ч'**
  String hoursApprox(Object h);

  /// No description provided for @editName.
  ///
  /// In ru, this message translates to:
  /// **'Изменить имя'**
  String get editName;

  /// No description provided for @nameUpdated.
  ///
  /// In ru, this message translates to:
  /// **'Имя сохранено ✅'**
  String get nameUpdated;

  /// No description provided for @aiTitle.
  ///
  /// In ru, this message translates to:
  /// **'AI-гид'**
  String get aiTitle;

  /// No description provided for @aiButton.
  ///
  /// In ru, this message translates to:
  /// **'Спросить AI-гида'**
  String get aiButton;

  /// No description provided for @aiClear.
  ///
  /// In ru, this message translates to:
  /// **'Новый разговор'**
  String get aiClear;

  /// No description provided for @aiHint.
  ///
  /// In ru, this message translates to:
  /// **'Спросите про поездку…'**
  String get aiHint;

  /// No description provided for @aiWelcome.
  ///
  /// In ru, this message translates to:
  /// **'Сәлем! Я AI-гид Сапар'**
  String get aiWelcome;

  /// No description provided for @aiWelcomeText.
  ///
  /// In ru, this message translates to:
  /// **'Подскажу, куда поехать, когда лучше и что взять с собой'**
  String get aiWelcomeText;

  /// No description provided for @aiIdea1.
  ///
  /// In ru, this message translates to:
  /// **'Куда съездить на выходные из Алматы?'**
  String get aiIdea1;

  /// No description provided for @aiIdea2.
  ///
  /// In ru, this message translates to:
  /// **'Что посмотреть в Астане за один день?'**
  String get aiIdea2;

  /// No description provided for @aiIdea3.
  ///
  /// In ru, this message translates to:
  /// **'Посоветуй исторические места Шымкента и Туркестана'**
  String get aiIdea3;

  /// No description provided for @aiIdea4.
  ///
  /// In ru, this message translates to:
  /// **'Что взять с собой в Чарынский каньон?'**
  String get aiIdea4;

  /// No description provided for @aiDisclaimer.
  ///
  /// In ru, this message translates to:
  /// **'Ответы генерирует ИИ (Gemini) и могут быть неточными. Цены в приложении учебные.'**
  String get aiDisclaimer;

  /// No description provided for @aiError.
  ///
  /// In ru, this message translates to:
  /// **'Гид не ответил 😔 Проверьте интернет и попробуйте ещё раз.'**
  String get aiError;

  /// No description provided for @phoneLabel.
  ///
  /// In ru, this message translates to:
  /// **'Телефон'**
  String get phoneLabel;

  /// No description provided for @editPhone.
  ///
  /// In ru, this message translates to:
  /// **'Изменить телефон'**
  String get editPhone;

  /// No description provided for @phoneUpdated.
  ///
  /// In ru, this message translates to:
  /// **'Телефон сохранён ✅'**
  String get phoneUpdated;

  /// No description provided for @phoneEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Не указан'**
  String get phoneEmpty;

  /// No description provided for @retry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retry;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
