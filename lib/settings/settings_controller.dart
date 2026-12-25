import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum DistanceUnit { kilometres, miles }

enum MapApp { google, apple, waze }

class SettingsController extends ChangeNotifier {
  SettingsController(this._prefs) {
    _read();
  }

  static Future<SettingsController> load() async {
    try {
      return SettingsController(await SharedPreferences.getInstance());
    } catch (_) {
      // Browsers can block storage. Run with the defaults.
      return SettingsController(null);
    }
  }

  static const textScales = [0.9, 1.0, 1.15, 1.3, 1.5];

  static const _language = 'language';
  static const _theme = 'theme';
  static const _textScale = 'textScale';
  static const _reduceMotion = 'reduceMotion';
  static const _distanceUnit = 'distanceUnit';
  static const _mapApp = 'mapApp';
  static const _saved = 'savedPlaces';

  final SharedPreferences? _prefs;

  /// Null until a language is picked on first launch.
  Locale? locale;
  ThemeMode themeMode = ThemeMode.system;
  double textScale = 1;
  bool reduceMotion = false;
  DistanceUnit distanceUnit = DistanceUnit.kilometres;
  MapApp mapApp = MapApp.google;

  /// Place ids, newest first.
  List<String> savedPlaces = const [];

  void _read() {
    final language = _stored<String>(_language);
    locale = language == 'ar' || language == 'en' ? Locale(language!) : null;
    themeMode = _enumOf(ThemeMode.values, _theme, ThemeMode.system);
    final scale = _stored<double>(_textScale);
    textScale = textScales.contains(scale) ? scale! : 1;
    reduceMotion = _stored<bool>(_reduceMotion) ?? false;
    distanceUnit = _enumOf(DistanceUnit.values, _distanceUnit, DistanceUnit.kilometres);
    mapApp = _enumOf(MapApp.values, _mapApp, MapApp.google);
    final saved = _stored<List<Object?>>(_saved) ?? const [];
    savedPlaces = List.unmodifiable(saved.whereType<String>());
  }

  /// Null if the value is missing or has another type.
  T? _stored<T>(String key) {
    final value = _prefs?.get(key);
    return value is T ? value : null;
  }

  T _enumOf<T extends Enum>(List<T> values, String key, T fallback) =>
      values.asNameMap()[_stored<String>(key)] ?? fallback;

  void setLanguage(String languageCode) {
    locale = Locale(languageCode);
    _prefs?.setString(_language, languageCode);
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    themeMode = mode;
    _prefs?.setString(_theme, mode.name);
    notifyListeners();
  }

  void setTextScale(double scale) {
    textScale = scale;
    _prefs?.setDouble(_textScale, scale);
    notifyListeners();
  }

  void setReduceMotion(bool value) {
    reduceMotion = value;
    _prefs?.setBool(_reduceMotion, value);
    notifyListeners();
  }

  void setDistanceUnit(DistanceUnit unit) {
    distanceUnit = unit;
    _prefs?.setString(_distanceUnit, unit.name);
    notifyListeners();
  }

  void setMapApp(MapApp app) {
    mapApp = app;
    _prefs?.setString(_mapApp, app.name);
    notifyListeners();
  }

  bool isSaved(String placeId) => savedPlaces.contains(placeId);

  void toggleSaved(String placeId) => _setSaved(
    isSaved(placeId)
        ? savedPlaces.where((id) => id != placeId).toList()
        : [placeId, ...savedPlaces],
  );

  void clearSaved() => _setSaved(const []);

  /// Puts removed places back after any saved since.
  void restoreSaved(List<String> placeIds) => _setSaved({...savedPlaces, ...placeIds}.toList());

  void _setSaved(List<String> ids) {
    savedPlaces = List.unmodifiable(ids);
    _prefs?.setStringList(_saved, savedPlaces);
    notifyListeners();
  }

  /// Keeps the language and saved places.
  void resetToDefaults() {
    for (final key in [_theme, _textScale, _reduceMotion, _distanceUnit, _mapApp]) {
      _prefs?.remove(key);
    }
    themeMode = ThemeMode.system;
    textScale = 1;
    reduceMotion = false;
    distanceUnit = DistanceUnit.kilometres;
    mapApp = MapApp.google;
    notifyListeners();
  }
}

class Settings extends InheritedNotifier<SettingsController> {
  const Settings({super.key, required SettingsController controller, required super.child})
    : super(notifier: controller);

  static SettingsController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Settings>()!.notifier!;

  /// For callbacks. Does not listen.
  static SettingsController read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<Settings>()!.notifier!;
}
