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
}
