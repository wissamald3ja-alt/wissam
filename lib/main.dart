import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/catalog_controller.dart';
import 'location/location_controller.dart';
import 'settings/settings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['Readex Pro'], license);
  });
  final settings = await SettingsController.load();
  final catalog = CatalogController()..load().ignore();
  runApp(MasarApp(settings: settings, location: LocationController(), catalog: catalog));
}
