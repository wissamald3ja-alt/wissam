import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';
import 'governorates.dart' as bundled;
import 'governorates.dart' show PlaceEntry, PlaceIndex;
import 'services.dart';

/// The governorates and places on show.
///
/// Starts with the bundled ones, then takes hospitals and car rental offices from Supabase. The last
/// download is kept for when there is no connection.
class CatalogController extends ChangeNotifier {
  CatalogController({this._fetch = fetchServices});

  static const _stored = 'services';

  final Future<ServiceRows> Function() _fetch;

  List<Governorate> _governorates = bundled.governorates;
  PlaceIndex _index = bundled.bundledPlaces;

  Future<void> load() async {
    SharedPreferences? prefs;
    try {
      prefs = await SharedPreferences.getInstance();
      if (prefs.getString(_stored) case final stored?) {
        _show(jsonDecode(stored) as ServiceRows);
      }
    } catch (error) {
      debugPrint('Stored services not read: $error');
    }
    try {
      final rows = await _fetch();
      _show(rows);
      await prefs?.setString(_stored, jsonEncode(rows));
    } catch (error) {
      debugPrint('Services not loaded from Supabase: $error');
    }
  }

  void _show(ServiceRows rows) {
    _governorates = [
      for (final governorate in bundled.governorates) withServices(governorate, rows),
    ];
    _index = PlaceIndex(_governorates);
    notifyListeners();
  }

  List<Governorate> governoratesIn(Region region) => [
    for (final governorate in _governorates)
      if (governorate.region == region) governorate,
  ];

  Governorate governorate(String id) =>
      _governorates.firstWhere((governorate) => governorate.id == id);

  /// Bundled services can still be found after they are replaced, because they may be saved.
  PlaceEntry? findPlace(String id) => _index.find(id) ?? bundled.bundledPlaces.find(id);

  List<PlaceEntry> searchPlaces(String query) => _index.search(query);
}

class Catalog extends InheritedNotifier<CatalogController> {
  const Catalog({super.key, required CatalogController controller, required super.child})
    : super(notifier: controller);

  static CatalogController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Catalog>()!.notifier!;
}
