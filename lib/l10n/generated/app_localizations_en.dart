// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Masar Jordan';

  @override
  String get welcomeTitle => 'Welcome to Jordan';

  @override
  String get searchHint => 'Search places';

  @override
  String get clearSearch => 'Clear search';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String searchEmpty(String query) {
    return 'No match for “$query”';
  }

  @override
  String get regionNorth => 'The north';

  @override
  String get regionCentral => 'The centre';

  @override
  String get regionSouth => 'The south';

  @override
  String placeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
    );
    return '$_temp0';
  }

  @override
  String get saved => 'Saved';

  @override
  String get savedPlaces => 'Saved places';

  @override
  String get categoryTourist => 'Tourist locations';

  @override
  String get categoryEntertainment => 'Entertainment';

  @override
  String get categoryNature => 'Natural places';

  @override
  String get categoryAntiquities => 'Antiquities';

  @override
  String get categoryDams => 'Dams';

  @override
  String get categoryCulture => 'Culture and heritage';

  @override
  String get categoryMedical => 'Medical centres';

  @override
  String get categoryCarRental => 'Car rental';

  @override
  String placeSubtitle(String governorate, String category) {
    return '$governorate, $category';
  }

  @override
  String exploreGovernorate(String name) {
    return 'What to see in $name';
  }

  @override
  String get fromYou => 'From you (straight line)';

  @override
  String get locating => 'Finding your location…';

  @override
  String get showDistance => 'Show distance';

  @override
  String get locationDenied =>
      'Allow the app to use your location to see the distance.';

  @override
  String get locationBlocked =>
      'Location is blocked. Allow it in the settings of your browser or device.';

  @override
  String get locationOff => 'Location is turned off. Turn it on and try again.';

  @override
  String get locationFailed => 'Your location could not be found. Try again.';

  @override
  String get bestTime => 'Best time';

  @override
  String get address => 'Address';

  @override
  String get openingHours => 'Opening hours';

  @override
  String get visitLength => 'Visit length';

  @override
  String kilometres(int value) {
    return '$value km';
  }

  @override
  String miles(int value) {
    return '$value mi';
  }

  @override
  String get tip => 'Tip';

  @override
  String get whereItIs => 'Where it is';

  @override
  String mapLabel(String name) {
    return 'Map of Jordan showing $name';
  }

  @override
  String get approximateLocation => 'The pin marks the area, not the entrance.';

  @override
  String get openInMaps => 'Open in maps';

  @override
  String get searchInMaps => 'Search in maps';

  @override
  String serviceSearch(String category, String governorate) {
    return '$category in $governorate, Jordan';
  }

  @override
  String noServices(String governorate) {
    return 'Nothing is listed in $governorate yet. Search in maps for the nearest one.';
  }

  @override
  String callNumber(String number) {
    return 'Call $number';
  }

  @override
  String get showArabicName => 'Show the name in Arabic';

  @override
  String get showArabicNameHint => 'Show this to your driver.';

  @override
  String get savePlace => 'Save place';

  @override
  String get unsavePlace => 'Remove from saved places';

  @override
  String get close => 'Close';

  @override
  String get cancel => 'Cancel';

  @override
  String get undo => 'Undo';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get textSize => 'Text size';

  @override
  String get reduceMotion => 'Reduce motion';

  @override
  String get sectionDisplay => 'Language and display';

  @override
  String get sectionTravel => 'Travel';

  @override
  String get distanceUnit => 'Distances';

  @override
  String get unitKilometres => 'Kilometres';

  @override
  String get unitMiles => 'Miles';

  @override
  String get mapApp => 'Open locations in';

  @override
  String get mapGoogle => 'Google Maps';

  @override
  String get mapApple => 'Apple Maps';

  @override
  String get mapWaze => 'Waze';

  @override
  String emergency(String number) {
    return 'Emergency: $number';
  }

  @override
  String get emergencyNote => 'Police, ambulance and civil defence';

  @override
  String get sectionData => 'Your data';

  @override
  String savedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
      zero: 'Nothing saved yet',
    );
    return '$_temp0';
  }

  @override
  String get removeSaved => 'Remove all saved places';

  @override
  String get savedRemoved => 'Saved places removed';

  @override
  String get resetSettings => 'Reset settings';

  @override
  String get resetQuestion => 'Reset settings?';

  @override
  String get resetBody => 'Your language and saved places are kept.';

  @override
  String get settingsReset => 'Settings reset';

  @override
  String get sectionAbout => 'About';

  @override
  String photoBy(String author, String license) {
    return 'Photo: $author, $license';
  }

  @override
  String get photoCredits => 'Photo and map credits';

  @override
  String get photoCreditsNote =>
      'The photos listed here come from Wikimedia Commons and were cropped and resized for this app.';

  @override
  String get mapCredit => 'Governorate borders';

  @override
  String get servicesCredit => 'Hospital and car rental locations';

  @override
  String get licences => 'Open-source licences';

  @override
  String version(String number) {
    return 'Version $number';
  }

  @override
  String get travelNote =>
      'Check locally before you set out, and stay out of wadis when rain is forecast.';

  @override
  String get couldNotOpenMaps => 'The maps app could not be opened.';

  @override
  String couldNotOpenDialler(String number) {
    return 'This device can’t make calls. Dial $number from a phone.';
  }

  @override
  String get couldNotOpenLink => 'The link could not be opened.';
}
