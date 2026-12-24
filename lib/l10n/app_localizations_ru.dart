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

  @override
  String get tripDate => 'Дата поездки';

  @override
  String get chooseDate => 'Выберите дату поездки';

  @override
  String get noSeatsChooseOther => 'На эту дату мест нет, выберите другую';

  @override
  String get chooseGuide => 'Выберите гида';

  @override
  String get booking => 'Бронирование';

  @override
  String get whereFrom => 'Откуда едем';

  @override
  String meetingPoint(Object place) {
    return '📍 Сбор: $place';
  }

  @override
  String onTheWay(Object time) {
    return '🚌 В пути до места: $time';
  }

  @override
  String get tourFormat => 'Формат поездки';

  @override
  String tooFar(Object from) {
    return 'Далеко $from, выберите тур на 2 дня';
  }

  @override
  String get dateAndSeats => 'Дата и свободные места';

  @override
  String get otherDate => 'Другая дата в календаре';

  @override
  String selectedDate(Object date) {
    return 'Выбрано: $date';
  }

  @override
  String get departureTime => 'Время выезда';

  @override
  String get excursionLanguage => 'Язык экскурсии';

  @override
  String get guide => 'Гид';

  @override
  String noGuideLang(Object city) {
    return 'В филиале $city нет гида на этом языке';
  }

  @override
  String guideExperience(Object years, Object langs) {
    return 'Опыт $years лет · $langs';
  }

  @override
  String get guidesFictional => 'Имена гидов вымышленные: приложение учебное.';

  @override
  String get mealsIncluded => 'Питание · включено в цену';

  @override
  String get whatAwaits => 'Что вас ждёт';

  @override
  String get timeApprox => 'Время примерное, зависит от дороги и погоды.';

  @override
  String get howMany => 'Сколько человек';

  @override
  String pricePerPersonShort(Object price) {
    return '$price / чел.';
  }

  @override
  String get quantity => 'Количество';

  @override
  String get includedItems => 'Питание, гид, транспорт';

  @override
  String get included => 'включено';

  @override
  String get total => 'Итого';

  @override
  String get pricesDemo => 'Цены условные, приложение учебное.';

  @override
  String goToPayment(Object sum) {
    return 'Перейти к оплате · $sum';
  }

  @override
  String get bookingLost => 'Бронь потерялась';

  @override
  String get bookingLostText => 'Вернитесь и выберите поездку снова';

  @override
  String get paymentFailed => 'Оплата не прошла';

  @override
  String get payment => 'Оплата';

  @override
  String get demoPaymentNote =>
      'Демо-оплата: деньги не списываются, номер карты никуда не отправляется. Тестовая карта: 4242 4242 4242 4242, любой будущий срок и любой CVV.';

  @override
  String get cardNumber => 'Номер карты';

  @override
  String get cardHolder => 'Имя на карте';

  @override
  String get expiryHint => 'ММ/ГГ';

  @override
  String get bankChecking => 'Банк проверяет оплату…';

  @override
  String payAmount(Object sum) {
    return 'Оплатить $sum';
  }

  @override
  String get cardHolderPlaceholder => 'ИМЯ ФАМИЛИЯ';

  @override
  String get paymentConfirmed => 'Оплата подтверждена!';

  @override
  String get savedToTrips => 'Бронь сохранена в «Мои поездки»';

  @override
  String get bookingCode => 'Код брони';

  @override
  String paidWithCard(Object sum, Object last4) {
    return '$sum · карта •••• $last4';
  }

  @override
  String guideName(Object name) {
    return 'Гид: $name';
  }

  @override
  String get toPlaces => 'К местам';

  @override
  String get tourNotFound => 'Тур не найден';

  @override
  String comboSubtitle(Object days, Object places, Object from) {
    return '$days дня · $places мест · старт $from';
  }

  @override
  String get mealsIncludedShort => 'Питание · включено';

  @override
  String get pricePerPersonTitle => 'Цена за человека';

  @override
  String ifInCity(Object city) {
    return 'Если вы в городе $city';
  }

  @override
  String get noTravelToStart => 'Без дороги до старта';

  @override
  String get plusTrain => '+ поезд туда и обратно';

  @override
  String get comboIncludedNote =>
      'Гостиницы, автобус, гид и питание включены. Цены условные, приложение учебное.';

  @override
  String bookFrom(Object price) {
    return 'Забронировать · от $price';
  }

  @override
  String get chooseStartDate => 'Выберите дату начала тура';

  @override
  String get noSeats => 'На эту дату мест нет';

  @override
  String comboInfo(Object days, Object places) {
    return '$days дня · $places мест · гостиницы и питание включены';
  }

  @override
  String get whereAreYouFrom => 'Откуда вы';

  @override
  String trainIncluded(Object from, Object city, Object price) {
    return '🚆 Поезд $from в $city и обратно включён (+$price). Встретим на вокзале.';
  }

  @override
  String tourDates(Object start, Object end) {
    return 'Тур: $start — $end';
  }

  @override
  String get startDateAndSeats => 'Дата начала и свободные места';

  @override
  String totalFor(Object people) {
    return 'Итого за $people';
  }

  @override
  String get noSeatsLeft => 'Мест нет 😔';

  @override
  String seatsFree(Object left, Object total) {
    return 'Свободно $left из $total мест в группе';
  }

  @override
  String seatsShort(Object n) {
    return '$n мест';
  }

  @override
  String get none => 'нет';

  @override
  String get open => 'Открыть';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notifOn => 'Включены: акции и новые туры придут сюда';

  @override
  String get notifOff => 'Выключены или недоступны на этом устройстве';

  @override
  String get copyToken => 'Скопировать токен';

  @override
  String get tokenCopied => 'Токен скопирован';

  @override
  String progMeetGuide(Object name) {
    return 'Встреча с гидом: $name';
  }

  @override
  String get progWalkMain => 'Прогулка по главным точкам с рассказом гида';

  @override
  String get progPhotoFree => 'Фотостоп и свободное время';

  @override
  String get progTeaStories => 'Чай с баурсаками и истории о месте';

  @override
  String get progEndExcursion => 'Окончание экскурсии';

  @override
  String progGatherDepart(Object from) {
    return 'Сбор группы и выезд $from';
  }

  @override
  String progArrive(Object name) {
    return 'Прибытие: $name';
  }

  @override
  String progArriveCheckin(Object name) {
    return 'Прибытие: $name, заселение';
  }

  @override
  String get progWalkGuide => 'Прогулка с гидом';

  @override
  String get progLunchBesh => 'Обед: бешбармак или плов';

  @override
  String get progFreePhoto => 'Свободное время и фото';

  @override
  String get progDepartBack => 'Выезд обратно';

  @override
  String get progDepartBackNight => 'Выезд обратно, ночь в пути';

  @override
  String progReturnTo(Object city) {
    return 'Возвращение в $city';
  }

  @override
  String progNightDepart(Object from, Object hours) {
    return 'Выезд $from, ночь в пути ($hours)';
  }

  @override
  String get progBreakfast => 'Завтрак';

  @override
  String get progLunch => 'Обед';

  @override
  String get progCampfire => 'Ужин у костра: шашлык и лепёшки';

  @override
  String get progMorningWalk => 'Утренняя прогулка и фото';

  @override
  String get progEve => 'Накануне';

  @override
  String progDay(Object n) {
    return 'День $n';
  }

  @override
  String get hoursLess => 'меньше часа';

  @override
  String hoursApprox(Object h) {
    return '≈ $h ч';
  }

  @override
  String get editName => 'Изменить имя';

  @override
  String get nameUpdated => 'Имя сохранено ✅';

  @override
  String get aiTitle => 'AI-гид';

  @override
  String get aiButton => 'Спросить AI-гида';

  @override
  String get aiClear => 'Новый разговор';

  @override
  String get aiHint => 'Спросите про поездку…';

  @override
  String get aiWelcome => 'Сәлем! Я AI-гид Сапар';

  @override
  String get aiWelcomeText =>
      'Подскажу, куда поехать, когда лучше и что взять с собой';

  @override
  String get aiIdea1 => 'Куда съездить на выходные из Алматы?';

  @override
  String get aiIdea2 => 'Что посмотреть в Астане за один день?';

  @override
  String get aiIdea3 => 'Посоветуй исторические места Шымкента и Туркестана';

  @override
  String get aiIdea4 => 'Что взять с собой в Чарынский каньон?';

  @override
  String get aiDisclaimer =>
      'Ответы генерирует ИИ (Gemini) и могут быть неточными. Цены в приложении учебные.';

  @override
  String get aiError =>
      'Гид не ответил 😔 Проверьте интернет и попробуйте ещё раз.';

  @override
  String get phoneLabel => 'Телефон';

  @override
  String get editPhone => 'Изменить телефон';

  @override
  String get phoneUpdated => 'Телефон сохранён ✅';

  @override
  String get phoneEmpty => 'Не указан';

  @override
  String get retry => 'Повторить';
}
