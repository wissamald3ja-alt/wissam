import 'package:flutter_test/flutter_test.dart';
import 'package:masar_jordan/l10n/formats.dart';
import 'package:masar_jordan/links.dart';
import 'package:masar_jordan/settings/settings_controller.dart';
import 'package:masar_jordan/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('defaults', () async {
    final settings = await SettingsController.load();
    expect(settings.locale, isNull);
    expect(settings.themeMode, ThemeMode.system);
    expect(settings.textScale, 1);
    expect(settings.reduceMotion, isFalse);
    expect(settings.distanceUnit, DistanceUnit.kilometres);
    expect(settings.mapApp, MapApp.google);
    expect(settings.savedPlaces, isEmpty);
  });

  test('settings are saved', () async {
    (await SettingsController.load())
      ..setLanguage('ar')
      ..setThemeMode(ThemeMode.dark)
      ..setTextScale(1.3)
      ..setReduceMotion(true)
      ..setDistanceUnit(DistanceUnit.miles)
      ..setMapApp(MapApp.waze)
      ..toggleSaved('petra')
      ..toggleSaved('dana');
    final settings = await SettingsController.load();
    expect(settings.locale, const Locale('ar'));
    expect(settings.themeMode, ThemeMode.dark);
    expect(settings.textScale, 1.3);
    expect(settings.reduceMotion, isTrue);
    expect(settings.distanceUnit, DistanceUnit.miles);
    expect(settings.mapApp, MapApp.waze);
    expect(settings.savedPlaces, ['dana', 'petra']);
  });

  test('ignores invalid stored values', () async {
    SharedPreferences.setMockInitialValues({
      'language': 'fr',
      'theme': 'sepia',
      'textScale': 9.0,
      'mapApp': 'paper',
    });
    final settings = await SettingsController.load();
    expect(settings.locale, isNull);
    expect(settings.themeMode, ThemeMode.system);
    expect(settings.textScale, 1);
    expect(settings.mapApp, MapApp.google);
  });

  test('undo keeps places saved after the removal', () async {
    final settings = await SettingsController.load()
      ..toggleSaved('petra')
      ..toggleSaved('dana');
    final removed = settings.savedPlaces;
    settings
      ..clearSaved()
      ..toggleSaved('wadi-rum')
      ..restoreSaved(removed);
    expect(settings.savedPlaces, ['wadi-rum', 'dana', 'petra']);
  });

  test('works without storage', () {
    final settings = SettingsController(null)
      ..setLanguage('ar')
      ..toggleSaved('petra')
      ..resetToDefaults();
    expect(settings.locale, const Locale('ar'));
    expect(settings.savedPlaces, ['petra']);
  });

  test('themes with the same options are equal', () {
    expect(AppTheme.light(arabic: false), AppTheme.light(arabic: false));
    expect(AppTheme.dark(arabic: true), AppTheme.dark(arabic: true));
  });

  test('text and list styles use the app font', () {
    for (final theme in [AppTheme.light(arabic: false), AppTheme.dark(arabic: true)]) {
      expect(theme.textTheme.bodyLarge?.fontFamily, 'Readex Pro');
      expect(theme.listTileTheme.titleTextStyle?.fontFamily, 'Readex Pro');
      expect(theme.listTileTheme.subtitleTextStyle?.fontFamily, 'Readex Pro');
    }
  });

  test('reads valid values next to invalid ones', () async {
    SharedPreferences.setMockInitialValues({
      'language': 'en',
      'theme': 1,
      'savedPlaces': ['petra'],
    });
    final settings = await SettingsController.load();
    expect(settings.locale, const Locale('en'));
    expect(settings.themeMode, ThemeMode.system);
    expect(settings.savedPlaces, ['petra']);
  });

  test('reset keeps the language and saved places', () async {
    final settings = await SettingsController.load()
      ..setLanguage('en')
      ..setThemeMode(ThemeMode.dark)
      ..setTextScale(1.5)
      ..setReduceMotion(true)
      ..setDistanceUnit(DistanceUnit.miles)
      ..setMapApp(MapApp.waze)
      ..toggleSaved('petra')
      ..resetToDefaults();
    for (final reset in [settings, await SettingsController.load()]) {
      expect(reset.themeMode, ThemeMode.system);
      expect(reset.textScale, 1);
      expect(reset.reduceMotion, isFalse);
      expect(reset.distanceUnit, DistanceUnit.kilometres);
      expect(reset.mapApp, MapApp.google);
      expect(reset.locale, const Locale('en'));
      expect(reset.savedPlaces, ['petra']);
    }
  });

  test('formatVisit', () {
    expect(formatVisit(0.5, 1, 'en'), '30 minutes to 1 hour');
    expect(formatVisit(0.25, 0.5, 'en'), '15 to 30 minutes');
    expect(formatVisit(1, 2, 'en'), '1 to 2 hours');
    expect(formatVisit(1.5, 3, 'en'), '1.5 to 3 hours');
    expect(formatVisit(1, 1, 'en'), 'About 1 hour');
    expect(formatVisit(0.5, 1, 'ar'), 'من نصف ساعة إلى ساعة');
    expect(formatVisit(1, 2, 'ar'), 'من ساعة إلى ساعتين');
    expect(formatVisit(1.5, 3, 'ar'), 'من ساعة ونصف إلى 3 ساعات');
    expect(formatVisit(2, 2, 'ar'), 'نحو ساعتين');
  });

  test('plurals and distances', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect(en.placeCount(1), '1 place');
    expect(en.placeCount(12), '12 places');
    expect(ar.placeCount(1), 'مكان واحد');
    expect(ar.placeCount(2), 'مكانان');
    expect(ar.placeCount(3), '3 أماكن');
    expect(ar.placeCount(12), '12 مكانًا');
    expect(formatDistance(en, 100, DistanceUnit.kilometres), '100 km');
    expect(formatDistance(en, 100, DistanceUnit.miles), '62 mi');
    expect(formatDistance(ar, 100, DistanceUnit.kilometres), '100 كم');
  });

  test('mapLink', () {
    expect(
      mapLink(MapApp.google, 30.3285, 35.4444).toString(),
      'https://www.google.com/maps/search/?api=1&query=30.3285%2C35.4444',
    );
    expect(
      mapLink(MapApp.apple, 30.3285, 35.4444).toString(),
      'https://maps.apple.com/?ll=30.3285%2C35.4444&q=30.3285%2C35.4444',
    );
    expect(mapLink(MapApp.waze, 30.3285, 35.4444).queryParameters['ll'], '30.3285,35.4444');
  });

  test('mapSearchLink', () {
    expect(
      mapSearchLink(MapApp.google, 'Karak hospital').toString(),
      'https://www.google.com/maps/search/?api=1&query=Karak+hospital',
    );
    expect(mapSearchLink(MapApp.apple, 'مستشفى الكرك').queryParameters['q'], 'مستشفى الكرك');
    expect(mapSearchLink(MapApp.waze, 'مستشفى الكرك').queryParameters['q'], 'مستشفى الكرك');
  });

  test('callLink', () {
    expect(callLink('05 324 4100').toString(), 'tel:053244100');
  });
}
