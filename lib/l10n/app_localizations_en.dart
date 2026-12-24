// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sapar';

  @override
  String get tabPlaces => 'Places';

  @override
  String get tabTrips => 'Trips';

  @override
  String get tabFavorites => 'Favorites';

  @override
  String get tabProfile => 'Profile';

  @override
  String get logoutQuestion => 'Sign out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get logout => 'Sign out';

  @override
  String get traveler => 'Traveler';

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageTitle => 'App language';

  @override
  String get logoutButton => 'Sign out';

  @override
  String get enterEmailToReset => 'Enter your email to reset the password';

  @override
  String get welcomeBack => 'Welcome back!';

  @override
  String get loginSubtitle => 'Sign in to continue your journey';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get signIn => 'Sign in';

  @override
  String get noAccount => 'No account?';

  @override
  String get signUp => 'Sign up';

  @override
  String get registration => 'Sign up';

  @override
  String get registerSubtitle => 'Create an account in a minute';

  @override
  String get nameLabel => 'Name';

  @override
  String get repeatPassword => 'Repeat password';

  @override
  String get passwordsDontMatch => 'Passwords do not match';

  @override
  String get createAccount => 'Create account';

  @override
  String get onb1Title => 'Discover Kazakhstan';

  @override
  String get onb1Text =>
      'Charyn, Kolsai, Burabay, Turkistan — the best places of the country in one app.';

  @override
  String get onb2Title => 'Choose by reviews';

  @override
  String get onb2Text =>
      'Ratings and reviews from travelers show where it is worth going.';

  @override
  String get onb3Title => 'Book tours';

  @override
  String get onb3Text =>
      'Guided tours from Almaty, Astana and Shymkent in Kazakh, Russian or English.';

  @override
  String get skip => 'Skip';

  @override
  String get start => 'Start';

  @override
  String get next => 'Next';

  @override
  String get splashSubtitle => 'Travel across Kazakhstan';

  @override
  String noPhotosError(String error) {
    return '$error. Places are shown without photos';
  }

  @override
  String get popular => 'Popular';

  @override
  String get combos => 'Combo tours · several places at once';

  @override
  String allPlaces(int count) {
    return 'All places · $count';
  }

  @override
  String get nothingFound => 'Nothing found';

  @override
  String get nothingFoundHint => 'Try another name or category';

  @override
  String get goodMorning => 'Good morning! ☀️';

  @override
  String get goodDay => 'Good afternoon! 👋';

  @override
  String get goodEvening => 'Good evening! 🌙';

  @override
  String get whereToGo => 'Where shall we go\nin Kazakhstan?';

  @override
  String get searchHint => 'Find a place or region';

  @override
  String get all => '🇰🇿 All';

  @override
  String get catNature => 'Nature';

  @override
  String get catHistory => 'History';

  @override
  String get catCity => 'Cities';

  @override
  String get placeNotFound => 'Place not found';

  @override
  String get backToList => 'Go back to the list';

  @override
  String get bookTrip => 'Book a trip';

  @override
  String get region => 'Region';

  @override
  String get category => 'Category';

  @override
  String get aboutPlace => 'About the place';

  @override
  String get wikiSource => 'Description and photo: Wikipedia';

  @override
  String get descriptionInRussian => 'The description is in Russian';

  @override
  String get toursAndPrices => 'Tours and prices';

  @override
  String pricesNote(String city) {
    return 'Prices from the nearest branch ($city). From other cities the price differs depending on the road. Meals, guide and transport are included.';
  }

  @override
  String get perPerson => 'per person';

  @override
  String get tourExcursion => 'Guided excursion';

  @override
  String get tourDay => 'One-day tour';

  @override
  String get tourTwoDays => 'Two-day tour';

  @override
  String get tourCombo => 'Combo tour';

  @override
  String get wantToVisit => 'Want to visit';

  @override
  String get emptyFavTitle => 'Nothing here yet';

  @override
  String get emptyFavText => 'Tap the heart on a place and it will appear here';

  @override
  String get seePlaces => 'See places';

  @override
  String favHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '$count place',
    );
    return '$_temp0 planned · swipe left to remove';
  }

  @override
  String fromPrice(String price) {
    return 'from $price';
  }

  @override
  String get myTrips => 'My trips';

  @override
  String get noTrips => 'No trips yet';

  @override
  String get noTripsText =>
      'Choose a place, book a tour, and it will appear here';

  @override
  String get choosePlace => 'Choose a place';

  @override
  String people(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '$count person',
    );
    return '$_temp0';
  }

  @override
  String tripDateLine(String date, String time, String people) {
    return '$date, departure $time · $people';
  }

  @override
  String get paid => '✅ Paid';

  @override
  String guideCode(String guide, String code) {
    return 'Guide $guide · code $code';
  }

  @override
  String get cancelBookingQuestion => 'Cancel the booking?';

  @override
  String get no => 'No';

  @override
  String get cancelConfirm => 'Cancel it';

  @override
  String get editMenu => '✏️ Edit';

  @override
  String get cancelMenu => '🗑️ Cancel booking';

  @override
  String get editTrip => 'Edit trip';

  @override
  String newTotal(String sum) {
    return 'New total: $sum';
  }

  @override
  String get save => 'Save';

  @override
  String get noRatings => 'No ratings yet';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ratings',
      one: '$count rating',
    );
    return '$_temp0';
  }

  @override
  String get reviews => 'Reviews';

  @override
  String get leaveReview => 'Write';

  @override
  String get noReviews =>
      'No reviews yet. Be the first to tell about this place!';

  @override
  String get deleteMyReview => 'Delete my review';

  @override
  String get yourReview => 'Your review';

  @override
  String get reviewHint => 'What did you like? What do you recommend?';

  @override
  String get sending => 'Sending…';

  @override
  String get publish => 'Publish';

  @override
  String get popularBadge => '⭐ Popular';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get addedFavorite => 'Added to favorites ❤️';

  @override
  String get removedFavorite => 'Removed from favorites';

  @override
  String comboBadge(int days, int places) {
    return '$days days · $places places';
  }

  @override
  String get password => 'Password';

  @override
  String get tripDate => 'Trip date';

  @override
  String get chooseDate => 'Choose a trip date';

  @override
  String get noSeatsChooseOther => 'No seats on this date, choose another';

  @override
  String get chooseGuide => 'Choose a guide';

  @override
  String get booking => 'Booking';

  @override
  String get whereFrom => 'Departure city';

  @override
  String meetingPoint(Object place) {
    return '📍 Meeting point: $place';
  }

  @override
  String onTheWay(Object time) {
    return '🚌 Travel time: $time';
  }

  @override
  String get tourFormat => 'Trip format';

  @override
  String tooFar(Object from) {
    return 'Too far $from, choose the 2-day tour';
  }

  @override
  String get dateAndSeats => 'Date and free seats';

  @override
  String get otherDate => 'Pick another date';

  @override
  String selectedDate(Object date) {
    return 'Selected: $date';
  }

  @override
  String get departureTime => 'Departure time';

  @override
  String get excursionLanguage => 'Tour language';

  @override
  String get guide => 'Guide';

  @override
  String noGuideLang(Object city) {
    return 'No guide speaks this language in $city';
  }

  @override
  String guideExperience(Object years, Object langs) {
    return '$years years of experience · $langs';
  }

  @override
  String get guidesFictional =>
      'Guide names are fictional: this is a study app.';

  @override
  String get mealsIncluded => 'Meals · included in the price';

  @override
  String get whatAwaits => 'What awaits you';

  @override
  String get timeApprox =>
      'Times are approximate and depend on roads and weather.';

  @override
  String get howMany => 'How many people';

  @override
  String pricePerPersonShort(Object price) {
    return '$price / person';
  }

  @override
  String get quantity => 'Quantity';

  @override
  String get includedItems => 'Meals, guide, transport';

  @override
  String get included => 'included';

  @override
  String get total => 'Total';

  @override
  String get pricesDemo => 'Prices are illustrative: this is a study app.';

  @override
  String goToPayment(Object sum) {
    return 'Go to payment · $sum';
  }

  @override
  String get bookingLost => 'Booking not found';

  @override
  String get bookingLostText => 'Go back and choose the trip again';

  @override
  String get paymentFailed => 'Payment failed';

  @override
  String get payment => 'Payment';

  @override
  String get demoPaymentNote =>
      'Demo payment: no money is charged and the card number is not sent anywhere. Test card: 4242 4242 4242 4242, any future date and any CVV.';

  @override
  String get cardNumber => 'Card number';

  @override
  String get cardHolder => 'Name on card';

  @override
  String get expiryHint => 'MM/YY';

  @override
  String get bankChecking => 'The bank is checking the payment…';

  @override
  String payAmount(Object sum) {
    return 'Pay $sum';
  }

  @override
  String get cardHolderPlaceholder => 'NAME SURNAME';

  @override
  String get paymentConfirmed => 'Payment confirmed!';

  @override
  String get savedToTrips => 'The booking is saved in “My trips”';

  @override
  String get bookingCode => 'Booking code';

  @override
  String paidWithCard(Object sum, Object last4) {
    return '$sum · card •••• $last4';
  }

  @override
  String guideName(Object name) {
    return 'Guide: $name';
  }

  @override
  String get toPlaces => 'To places';

  @override
  String get tourNotFound => 'Tour not found';

  @override
  String comboSubtitle(Object days, Object places, Object from) {
    return '$days days · $places places · start $from';
  }

  @override
  String get mealsIncludedShort => 'Meals · included';

  @override
  String get pricePerPersonTitle => 'Price per person';

  @override
  String ifInCity(Object city) {
    return 'If you are in $city';
  }

  @override
  String get noTravelToStart => 'No travel to the start';

  @override
  String get plusTrain => '+ round-trip train';

  @override
  String get comboIncludedNote =>
      'Hotels, bus, guide and meals included. Prices are illustrative: this is a study app.';

  @override
  String bookFrom(Object price) {
    return 'Book · from $price';
  }

  @override
  String get chooseStartDate => 'Choose the tour start date';

  @override
  String get noSeats => 'No seats on this date';

  @override
  String comboInfo(Object days, Object places) {
    return '$days days · $places places · hotels and meals included';
  }

  @override
  String get whereAreYouFrom => 'Where are you from';

  @override
  String trainIncluded(Object from, Object city, Object price) {
    return '🚆 Round-trip train $from to $city is included (+$price). We will meet you at the station.';
  }

  @override
  String tourDates(Object start, Object end) {
    return 'Tour: $start — $end';
  }

  @override
  String get startDateAndSeats => 'Start date and free seats';

  @override
  String totalFor(Object people) {
    return 'Total for $people';
  }

  @override
  String get noSeatsLeft => 'No seats 😔';

  @override
  String seatsFree(Object left, Object total) {
    return '$left of $total seats free in the group';
  }

  @override
  String seatsShort(Object n) {
    return '$n seats';
  }

  @override
  String get none => 'none';

  @override
  String get open => 'Open';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifOn => 'On: deals and new tours will arrive here';

  @override
  String get notifOff => 'Off or unavailable on this device';

  @override
  String get copyToken => 'Copy token';

  @override
  String get tokenCopied => 'Token copied';

  @override
  String progMeetGuide(Object name) {
    return 'Meet your guide: $name';
  }

  @override
  String get progWalkMain => 'Walk around the main sights with the guide';

  @override
  String get progPhotoFree => 'Photo stop and free time';

  @override
  String get progTeaStories => 'Tea with baursaks and stories about the place';

  @override
  String get progEndExcursion => 'End of the tour';

  @override
  String progGatherDepart(Object from) {
    return 'Group meets and departs $from';
  }

  @override
  String progArrive(Object name) {
    return 'Arrival: $name';
  }

  @override
  String progArriveCheckin(Object name) {
    return 'Arrival: $name, check-in';
  }

  @override
  String get progWalkGuide => 'Walk with the guide';

  @override
  String get progLunchBesh => 'Lunch: beshbarmak or plov';

  @override
  String get progFreePhoto => 'Free time and photos';

  @override
  String get progDepartBack => 'Departure back';

  @override
  String get progDepartBackNight => 'Departure back, overnight on the road';

  @override
  String progReturnTo(Object city) {
    return 'Return to $city';
  }

  @override
  String progNightDepart(Object from, Object hours) {
    return 'Departure $from, overnight on the road ($hours)';
  }

  @override
  String get progBreakfast => 'Breakfast';

  @override
  String get progLunch => 'Lunch';

  @override
  String get progCampfire => 'Campfire dinner: shashlik and flatbread';

  @override
  String get progMorningWalk => 'Morning walk and photos';

  @override
  String get progEve => 'The evening before';

  @override
  String progDay(Object n) {
    return 'Day $n';
  }

  @override
  String get hoursLess => 'under an hour';

  @override
  String hoursApprox(Object h) {
    return '≈ $h h';
  }

  @override
  String get editName => 'Change name';

  @override
  String get nameUpdated => 'Name saved ✅';

  @override
  String get aiTitle => 'AI guide';

  @override
  String get aiButton => 'Ask the AI guide';

  @override
  String get aiClear => 'New chat';

  @override
  String get aiHint => 'Ask about a trip…';

  @override
  String get aiWelcome => 'Hi! I am the Sapar AI guide';

  @override
  String get aiWelcomeText =>
      'I will tell you where to go, when it is best and what to take';

  @override
  String get aiIdea1 => 'Where can I go for a weekend from Almaty?';

  @override
  String get aiIdea2 => 'What can I see in Astana in one day?';

  @override
  String get aiIdea3 => 'Suggest historic places near Shymkent and Turkistan';

  @override
  String get aiIdea4 => 'What should I take to Charyn Canyon?';

  @override
  String get aiDisclaimer =>
      'Answers are generated by AI (Gemini) and may be inaccurate. Prices in the app are for study purposes.';

  @override
  String get aiError =>
      'The guide did not answer 😔 Check your internet and try again.';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get editPhone => 'Change phone';

  @override
  String get phoneUpdated => 'Phone saved ✅';

  @override
  String get phoneEmpty => 'Not set';

  @override
  String get retry => 'Retry';
}
