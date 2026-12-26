import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[delegate, ...GlobalMaterialLocalizations.delegates];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en')];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Masar Jordan'**
  String get appName;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Jordan'**
  String get welcomeTitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search places'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String searchResults(int count);

  /// No description provided for @searchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No match for “{query}”'**
  String searchEmpty(String query);

  /// No description provided for @regionNorth.
  ///
  /// In en, this message translates to:
  /// **'The north'**
  String get regionNorth;

  /// No description provided for @regionCentral.
  ///
  /// In en, this message translates to:
  /// **'The centre'**
  String get regionCentral;

  /// No description provided for @regionSouth.
  ///
  /// In en, this message translates to:
  /// **'The south'**
  String get regionSouth;

  /// No description provided for @placeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place} other{{count} places}}'**
  String placeCount(int count);

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Saved places'**
  String get savedPlaces;

  /// No description provided for @categoryTourist.
  ///
  /// In en, this message translates to:
  /// **'Tourist locations'**
  String get categoryTourist;

  /// No description provided for @categoryEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get categoryEntertainment;

  /// No description provided for @categoryNature.
  ///
  /// In en, this message translates to:
  /// **'Natural places'**
  String get categoryNature;

  /// No description provided for @categoryAntiquities.
  ///
  /// In en, this message translates to:
  /// **'Antiquities'**
  String get categoryAntiquities;

  /// No description provided for @categoryDams.
  ///
  /// In en, this message translates to:
  /// **'Dams'**
  String get categoryDams;

  /// No description provided for @categoryCulture.
  ///
  /// In en, this message translates to:
  /// **'Culture and heritage'**
  String get categoryCulture;

  /// No description provided for @categoryMedical.
  ///
  /// In en, this message translates to:
  /// **'Medical centres'**
  String get categoryMedical;

  /// No description provided for @categoryCarRental.
  ///
  /// In en, this message translates to:
  /// **'Car rental'**
  String get categoryCarRental;

  /// No description provided for @placeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{governorate}, {category}'**
  String placeSubtitle(String governorate, String category);

  /// No description provided for @exploreGovernorate.
  ///
  /// In en, this message translates to:
  /// **'What to see in {name}'**
  String exploreGovernorate(String name);

  /// No description provided for @fromYou.
  ///
  /// In en, this message translates to:
  /// **'From you (straight line)'**
  String get fromYou;

  /// No description provided for @locating.
  ///
  /// In en, this message translates to:
  /// **'Finding your location…'**
  String get locating;

  /// No description provided for @showDistance.
  ///
  /// In en, this message translates to:
  /// **'Show distance'**
  String get showDistance;

  /// No description provided for @locationDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow the app to use your location to see the distance.'**
  String get locationDenied;

  /// No description provided for @locationBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location is blocked. Allow it in the settings of your browser or device.'**
  String get locationBlocked;

  /// No description provided for @locationOff.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off. Turn it on and try again.'**
  String get locationOff;

  /// No description provided for @locationFailed.
  ///
  /// In en, this message translates to:
  /// **'Your location could not be found. Try again.'**
  String get locationFailed;

  /// No description provided for @bestTime.
  ///
  /// In en, this message translates to:
  /// **'Best time'**
  String get bestTime;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @openingHours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get openingHours;

  /// No description provided for @visitLength.
  ///
  /// In en, this message translates to:
  /// **'Visit length'**
  String get visitLength;

  /// No description provided for @kilometres.
  ///
  /// In en, this message translates to:
  /// **'{value} km'**
  String kilometres(int value);

  /// No description provided for @miles.
  ///
  /// In en, this message translates to:
  /// **'{value} mi'**
  String miles(int value);

  /// No description provided for @tip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get tip;

  /// No description provided for @whereItIs.
  ///
  /// In en, this message translates to:
  /// **'Where it is'**
  String get whereItIs;

  /// No description provided for @mapLabel.
  ///
  /// In en, this message translates to:
  /// **'Map of Jordan showing {name}'**
  String mapLabel(String name);

  /// No description provided for @approximateLocation.
  ///
  /// In en, this message translates to:
  /// **'The pin marks the area, not the entrance.'**
  String get approximateLocation;

  /// No description provided for @openInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in maps'**
  String get openInMaps;

  /// No description provided for @searchInMaps.
  ///
  /// In en, this message translates to:
  /// **'Search in maps'**
  String get searchInMaps;

  /// No description provided for @serviceSearch.
  ///
  /// In en, this message translates to:
  /// **'{category} in {governorate}, Jordan'**
  String serviceSearch(String category, String governorate);

  /// No description provided for @noServices.
  ///
  /// In en, this message translates to:
  /// **'Nothing is listed in {governorate} yet. Search in maps for the nearest one.'**
  String noServices(String governorate);

  /// No description provided for @callNumber.
  ///
  /// In en, this message translates to:
  /// **'Call {number}'**
  String callNumber(String number);

  /// No description provided for @showArabicName.
  ///
  /// In en, this message translates to:
  /// **'Show the name in Arabic'**
  String get showArabicName;

  /// No description provided for @showArabicNameHint.
  ///
  /// In en, this message translates to:
  /// **'Show this to your driver.'**
  String get showArabicNameHint;

  /// No description provided for @savePlace.
  ///
  /// In en, this message translates to:
  /// **'Save place'**
  String get savePlace;

  /// No description provided for @unsavePlace.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved places'**
  String get unsavePlace;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @reduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get reduceMotion;

  /// No description provided for @sectionDisplay.
  ///
  /// In en, this message translates to:
  /// **'Language and display'**
  String get sectionDisplay;

  /// No description provided for @sectionTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get sectionTravel;

  /// No description provided for @distanceUnit.
  ///
  /// In en, this message translates to:
  /// **'Distances'**
  String get distanceUnit;

  /// No description provided for @unitKilometres.
  ///
  /// In en, this message translates to:
  /// **'Kilometres'**
  String get unitKilometres;

  /// No description provided for @unitMiles.
  ///
  /// In en, this message translates to:
  /// **'Miles'**
  String get unitMiles;

  /// No description provided for @mapApp.
  ///
  /// In en, this message translates to:
  /// **'Open locations in'**
  String get mapApp;

  /// No description provided for @mapGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google Maps'**
  String get mapGoogle;

  /// No description provided for @mapApple.
  ///
  /// In en, this message translates to:
  /// **'Apple Maps'**
  String get mapApple;

  /// No description provided for @mapWaze.
  ///
  /// In en, this message translates to:
  /// **'Waze'**
  String get mapWaze;

  /// No description provided for @emergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency: {number}'**
  String emergency(String number);

  /// No description provided for @emergencyNote.
  ///
  /// In en, this message translates to:
  /// **'Police, ambulance and civil defence'**
  String get emergencyNote;

  /// No description provided for @sectionData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get sectionData;

  /// No description provided for @savedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing saved yet} =1{1 place} other{{count} places}}'**
  String savedCount(int count);

  /// No description provided for @removeSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove all saved places'**
  String get removeSaved;

  /// No description provided for @savedRemoved.
  ///
  /// In en, this message translates to:
  /// **'Saved places removed'**
  String get savedRemoved;

  /// No description provided for @resetSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset settings'**
  String get resetSettings;

  /// No description provided for @resetQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reset settings?'**
  String get resetQuestion;

  /// No description provided for @resetBody.
  ///
  /// In en, this message translates to:
  /// **'Your language and saved places are kept.'**
  String get resetBody;

  /// No description provided for @settingsReset.
  ///
  /// In en, this message translates to:
  /// **'Settings reset'**
  String get settingsReset;

  /// No description provided for @sectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get sectionAbout;

  /// No description provided for @photoBy.
  ///
  /// In en, this message translates to:
  /// **'Photo: {author}, {license}'**
  String photoBy(String author, String license);

  /// No description provided for @photoCredits.
  ///
  /// In en, this message translates to:
  /// **'Photo and map credits'**
  String get photoCredits;

  /// No description provided for @photoCreditsNote.
  ///
  /// In en, this message translates to:
  /// **'The photos listed here come from Wikimedia Commons and were cropped and resized for this app.'**
  String get photoCreditsNote;

  /// No description provided for @mapCredit.
  ///
  /// In en, this message translates to:
  /// **'Governorate borders'**
  String get mapCredit;

  /// No description provided for @servicesCredit.
  ///
  /// In en, this message translates to:
  /// **'Hospital and car rental locations'**
  String get servicesCredit;

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get licences;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {number}'**
  String version(String number);

  /// No description provided for @travelNote.
  ///
  /// In en, this message translates to:
  /// **'Check locally before you set out, and stay out of wadis when rain is forecast.'**
  String get travelNote;

  /// No description provided for @couldNotOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'The maps app could not be opened.'**
  String get couldNotOpenMaps;

  /// No description provided for @couldNotOpenDialler.
  ///
  /// In en, this message translates to:
  /// **'This device can’t make calls. Dial {number} from a phone.'**
  String couldNotOpenDialler(String number);

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'The link could not be opened.'**
  String get couldNotOpenLink;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
