import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart' show GeolocatorPlatform, LocationPermission;
import 'package:masar_jordan/app.dart';
import 'package:masar_jordan/data/catalog_controller.dart';
import 'package:masar_jordan/data/governorates.dart';
import 'package:masar_jordan/data/photo_credits.dart';
import 'package:masar_jordan/l10n/formats.dart';
import 'package:masar_jordan/location/location_controller.dart';
import 'package:masar_jordan/models/models.dart';
import 'package:masar_jordan/screens/governorate_screen.dart';
import 'package:masar_jordan/screens/home_screen.dart';
import 'package:masar_jordan/screens/language_screen.dart';
import 'package:masar_jordan/screens/place_screen.dart';
import 'package:masar_jordan/screens/places_screen.dart';
import 'package:masar_jordan/screens/settings_screen.dart';
import 'package:masar_jordan/settings/settings_controller.dart';
import 'package:masar_jordan/widgets/place_row.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'database_rows.dart';
import 'fake_geolocator.dart';

const _phone = Size(390, 844);
const _smallPhone = Size(320, 568);
const _tablet = Size(1024, 1366);
const _sideways = Size(852, 393);

Future<SettingsController> _open(
  WidgetTester tester, {
  String? language,
  Size size = _phone,
  Map<String, Object> stored = const {},
  FakeGeolocator? geolocator,
  CatalogController? catalog,
}) async {
  GeolocatorPlatform.instance = geolocator ?? FakeGeolocator();
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  if (size == _sideways) {
    tester.view.padding = const FakeViewPadding(left: 59, right: 59, bottom: 21);
  }
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({'language': ?language, ...stored});
  final settings = await SettingsController.load();
  await tester.pumpWidget(
    MasarApp(
      settings: settings,
      location: LocationController(),
      catalog: catalog ?? CatalogController(),
    ),
  );
  await tester.pumpAndSettle();
  return settings;
}

Future<void> _push(WidgetTester tester, Widget screen) async {
  tester
      .state<NavigatorState>(find.byType(Navigator).first)
      .push(MaterialPageRoute<void>(builder: (_) => screen))
      .ignore();
  await tester.pumpAndSettle();
}

Future<void> _pop(WidgetTester tester) async {
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await tester.pumpAndSettle();
}

Finder get _verticalList => find
    .byWidgetPredicate(
      (widget) => widget is Scrollable && widget.axisDirection == AxisDirection.down,
    )
    .hitTestable()
    .first;

Future<void> _scrollThrough(WidgetTester tester) async {
  final position = tester.state<ScrollableState>(_verticalList).position;
  while (position.pixels < position.maxScrollExtent) {
    final before = position.pixels;
    await tester.drag(_verticalList, const Offset(0, -300), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(position.pixels, greaterThan(before));
  }
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 300, scrollable: _verticalList);
  await tester.pumpAndSettle();
}

void _expectWholeWords(WidgetTester tester, Finder finder) {
  final paragraph = tester.renderObject<RenderParagraph>(finder);
  final text = paragraph.text.toPlainText();
  for (final word in RegExp(r'[^\s-]+').allMatches(text)) {
    final lines = paragraph
        .getBoxesForSelection(TextSelection(baseOffset: word.start, extentOffset: word.end))
        .map((box) => box.top.round())
        .toSet();
    expect(lines, hasLength(1), reason: '"${word[0]}" in "$text"');
  }
}

/// Records opened links.
List<Uri> _mockLauncher(WidgetTester tester, {bool opens = true}) {
  final opened = <Uri>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/url_launcher'),
    (call) async {
      opened.add(Uri.parse((call.arguments as Map)['url'] as String));
      return opens;
    },
  );
  return opened;
}

void main() {
  final irbid = governorates.first;

  testWidgets('language screen is shown once', (tester) async {
    await _open(tester);
    expect(find.byType(LanguageScreen), findsOneWidget);
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(find.byType(LanguageScreen), findsNothing);
    expect(find.text('أهلًا بك في الأردن'), findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(CustomScrollView))), TextDirection.rtl);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MasarApp(
        settings: await SettingsController.load(),
        location: LocationController(),
        catalog: CatalogController(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(LanguageScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('double tap on a language only opens the home screen', (tester) async {
    await _open(tester);
    final button = tester.getCenter(find.text('English'));
    await tester.tapAt(button);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tapAt(button);
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Jordan'), findsOneWidget);
    expect(find.byType(GovernorateScreen), findsNothing);
  });

  testWidgets('home lists all governorates', (tester) async {
    await _open(tester, language: 'en');
    expect(find.text('Welcome to Jordan'), findsOneWidget);
    for (final governorate in governorates) {
      expect(find.text(governorate.name.en, skipOffstage: false), findsOneWidget);
    }
  });

  testWidgets('browse from home to a place and save it', (tester) async {
    final settings = await _open(tester, language: 'en');
    const category = PlaceCategory.tourist;
    final place = irbid.placesIn(category).first;
    final en = lookupAppLocalizations(const Locale('en'));

    await tester.ensureVisible(find.text(irbid.name.en));
    await tester.pumpAndSettle();
    await tester.tap(find.text(irbid.name.en), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(GovernorateScreen), findsOneWidget);

    final tile = find.text(category.title(en));
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.byType(PlacesScreen), findsOneWidget);

    await tester.tap(find.text(place.name.en));
    await tester.pumpAndSettle();
    expect(find.byType(PlaceScreen), findsOneWidget);
    expect(find.textContaining(photoCreditFor(place.photo)!.author), findsOneWidget);
    await tester.tap(find.byTooltip('Save place'));
    await tester.pumpAndSettle();
    expect(settings.savedPlaces, [place.id]);

    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byTooltip('Back').last);
      await tester.pumpAndSettle();
    }
    expect(find.text('Saved places', skipOffstage: false), findsOneWidget);

    await tester.ensureVisible(find.text(place.name.en));
    await tester.pumpAndSettle();
    await tester.tap(find.text(place.name.en));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove from saved places'));
    await tester.pumpAndSettle();
    expect(settings.savedPlaces, isEmpty);
  });

  testWidgets('open in maps', (tester) async {
    final opened = _mockLauncher(tester, opens: false);
    await _open(tester, language: 'en');
    final place = irbid.places.first;
    await _push(tester, PlaceScreen(place: place, governorate: irbid));
    await tester.tap(find.text('Open in maps'));
    await tester.pumpAndSettle();
    expect(opened.single.queryParameters['query'], '${place.lat},${place.lng}');
    expect(find.text('The maps app could not be opened.'), findsOneWidget);
  });

  testWidgets('open in maps uses the selected app', (tester) async {
    final opened = _mockLauncher(tester);
    await _open(tester, language: 'en', stored: {'mapApp': 'waze'});
    await _push(tester, PlaceScreen(place: irbid.places.first, governorate: irbid));
    await tester.tap(find.text('Open in maps'));
    await tester.pumpAndSettle();
    expect(opened.single.host, 'waze.com');
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('emergency call', (tester) async {
    final opened = _mockLauncher(tester, opens: false);
    await _open(tester, language: 'en');
    await _push(tester, const SettingsScreen());
    await _scrollTo(tester, find.text('Emergency: 911'));
    await tester.tap(find.text('Emergency: 911'));
    await tester.pumpAndSettle();
    expect(opened.single, Uri(scheme: 'tel', path: '911'));
    expect(find.text('This device can’t make calls. Dial 911 from a phone.'), findsOneWidget);
  });

  testWidgets('credits sheet', (tester) async {
    _mockLauncher(tester, opens: false);
    await _open(tester, language: 'en');
    await _push(tester, const SettingsScreen());
    await _scrollTo(tester, find.text('Photo and map credits'));
    await tester.tap(find.text('Photo and map credits'));
    await tester.pumpAndSettle();
    final credit = find.textContaining(photoCredits.first.licenseUrl);
    expect(credit, findsWidgets);
    await tester.tap(credit.first);
    await tester.tap(credit.first);
    await tester.pumpAndSettle();
    expect(credit, findsNothing);
    expect(find.byType(SettingsScreen), findsOneWidget);
    expect(find.text('The link could not be opened.'), findsOneWidget);
  });

  testWidgets('settings only count places that still exist', (tester) async {
    await _open(
      tester,
      language: 'en',
      stored: {
        'savedPlaces': ['gone', irbid.places.first.id],
      },
    );
    await _push(tester, const SettingsScreen());
    await _scrollTo(tester, find.text('Remove all saved places'));
    expect(find.text('1 place'), findsOneWidget);
  });

  testWidgets('distance in miles', (tester) async {
    await _open(tester, language: 'en', stored: {'distanceUnit': 'miles'});
    await _push(tester, GovernorateScreen(governorate: irbid));
    expect(find.text('42 mi'), findsOneWidget);
  });

  testWidgets('distance is measured from the user', (tester) async {
    final geolocator = FakeGeolocator(permission: LocationPermission.denied);
    await _open(tester, language: 'en', geolocator: geolocator);
    expect(geolocator.requests, 0);
    await _push(tester, GovernorateScreen(governorate: irbid));
    expect(geolocator.requests, 1);
    expect(find.text('From you (straight line)'), findsOneWidget);
    expect(find.text('67 km'), findsOneWidget);
  });

  testWidgets('after a refusal, location is only asked for on a tap', (tester) async {
    final geolocator = FakeGeolocator(
      permission: LocationPermission.denied,
      answer: LocationPermission.denied,
    );
    await _open(tester, language: 'en', geolocator: geolocator);
    for (final governorate in governorates.take(3)) {
      await _push(tester, GovernorateScreen(governorate: governorate));
      expect(find.text('Show distance'), findsOneWidget);
      await _pop(tester);
    }
    expect(geolocator.requests, 1);

    await _push(tester, GovernorateScreen(governorate: irbid));
    await tester.tap(find.text('Show distance'));
    await tester.pumpAndSettle();
    expect(geolocator.requests, 2);
    expect(find.text('Allow the app to use your location to see the distance.'), findsOneWidget);

    geolocator.answer = LocationPermission.whileInUse;
    await tester.tap(find.text('Show distance'));
    await tester.pumpAndSettle();
    expect(find.text('67 km'), findsOneWidget);
    expect(find.text('Show distance'), findsNothing);
  });

  testWidgets('says why there is no distance', (tester) async {
    for (final (geolocator, message) in [
      (FakeGeolocator(permission: LocationPermission.deniedForever), 'Location is blocked.'),
      (FakeGeolocator(enabled: false), 'Location is turned off.'),
      (FakeGeolocator(finds: false), 'Your location could not be found.'),
    ]) {
      await tester.pumpWidget(const SizedBox());
      await _open(tester, language: 'en', geolocator: geolocator);
      await _push(tester, GovernorateScreen(governorate: irbid));
      await tester.tap(find.text('Show distance'));
      await tester.pumpAndSettle();
      expect(find.textContaining(message), findsOneWidget);
    }
  });

  testWidgets('hospital page', (tester) async {
    final opened = _mockLauncher(tester);
    await _open(tester, language: 'en');
    final (hospital, jerash) = bundledPlaces.find('jerash-government-hospital')!;
    await _push(tester, PlaceScreen(place: hospital, governorate: jerash));
    expect(find.text('Visit length'), findsNothing);
    expect(find.text('Best time'), findsNothing);

    await tester.tap(find.textContaining('02 634 0271'));
    await tester.pumpAndSettle();
    expect(opened.last, Uri(scheme: 'tel', path: '026340271'));
    await tester.tap(find.text('Emergency: 911'));
    await tester.pumpAndSettle();
    expect(opened.last, Uri(scheme: 'tel', path: '911'));

    // Its coordinates are approximate, so the maps app looks up the name.
    await tester.tap(find.text('Open in maps'));
    await tester.pumpAndSettle();
    expect(opened.last.queryParameters['query'], contains(hospital.name.ar));
  });

  testWidgets('car rental offices show their phone number', (tester) async {
    await _open(tester, language: 'en');
    final (office, madaba) = bundledPlaces.find('dead-sea-car-rental-madaba')!;
    await _push(tester, PlacesScreen(governorate: madaba, initialCategory: office.category));
    expect(find.text(office.name.en), findsOneWidget);
    expect(find.textContaining('05 324 4100'), findsOneWidget);
  });

  testWidgets('services from Supabase appear on open screens', (tester) async {
    final catalog = CatalogController(fetch: () async => databaseRows);
    await _open(tester, language: 'ar', catalog: catalog);
    final jerash = governorates.firstWhere((governorate) => governorate.id == 'jerash');
    await _push(
      tester,
      PlacesScreen(governorate: jerash, initialCategory: PlaceCategory.carRental),
    );
    expect(find.byType(PlaceRow), findsNothing);

    await catalog.load();
    await tester.pumpAndSettle();
    await tester.tap(find.text('جرش لتأجير السيارات'));
    await tester.pumpAndSettle();
    expect(find.text('العنوان'), findsOneWidget);
    expect(find.textContaining('077 735 6958'), findsOneWidget);
  });

  testWidgets('services without a description or English name', (tester) async {
    final catalog = CatalogController(fetch: () async => databaseRows);
    await _open(tester, language: 'en', catalog: catalog);
    await catalog.load();
    final (pharmacy, aqaba) = catalog.findPlace('medical-center-5')!;
    await _push(tester, PlaceScreen(place: pharmacy, governorate: aqaba));
    expect(find.text(pharmacy.name.ar), findsOneWidget);
    expect(find.text('Open 24 hours'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('place that is only in the database', (tester) async {
    final opened = _mockLauncher(tester);
    final catalog = CatalogController(
      fetch: () async => const {...databaseRows, 'places': placeRows},
    );
    await _open(tester, language: 'ar', catalog: catalog);
    await catalog.load();
    final (mosque, zarqa) = catalog.findPlace('place-64')!;
    await _push(tester, PlaceScreen(place: mosque, governorate: zarqa));
    expect(find.text('أفضل وقت'), findsNothing);
    expect(find.text('أوقات الدوام'), findsOneWidget);
    await tester.tap(find.text('افتح في الخرائط'));
    await tester.pumpAndSettle();
    expect(opened.single.queryParameters['query'], startsWith(mosque.name.ar));
  });

  testWidgets('governorate without a listed office offers a map search', (tester) async {
    final opened = _mockLauncher(tester);
    await _open(tester, language: 'en');
    final ajloun = governorates.firstWhere((governorate) => governorate.id == 'ajloun');
    await _push(tester, GovernorateScreen(governorate: ajloun));
    await tester.ensureVisible(find.text('Car rental'));
    await tester.pumpAndSettle();
    expect(find.text('Search in maps'), findsOneWidget);
    await tester.tap(find.text('Car rental'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Nothing is listed in Ajloun yet.'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Search in maps'));
    await tester.pumpAndSettle();
    expect(opened.single.queryParameters['query'], 'Car rental in Ajloun, Jordan');
  });

  testWidgets('place without a photo', (tester) async {
    final settings = await _open(tester, language: 'en');
    final (place, governorate) = bundledPlaces.find('little-petra')!;
    await _push(tester, PlaceScreen(place: place, governorate: governorate));
    final semantics = tester.ensureSemantics();
    expect(tester.getSemantics(find.text(place.name.en)), isSemantics(namesRoute: true));
    expect(
      tester.getSemantics(find.text(governorate.name.en)),
      isNot(isSemantics(namesRoute: true)),
    );
    semantics.dispose();
    await tester.tap(find.byTooltip('Save place'));
    await tester.pumpAndSettle();
    expect(settings.savedPlaces, [place.id]);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(PlaceScreen), findsNothing);
  });

  testWidgets('reset dialog scrolls at 200% text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _open(tester, language: 'en', size: _sideways);
    await _push(tester, const SettingsScreen());
    await _scrollTo(tester, find.text('Reset settings'));
    await tester.tap(find.text('Reset settings'));
    await tester.pumpAndSettle();
    final body = find.text('Your language and saved places are kept.');
    await tester.ensureVisible(body);
    await tester.pumpAndSettle();
    expect(body.hitTestable(), findsOneWidget);
  });

  testWidgets('reduce motion stops tab and sheet animations', (tester) async {
    await _open(tester, language: 'en', stored: {'reduceMotion': true});
    await _push(tester, PlacesScreen(governorate: irbid, initialCategory: PlaceCategory.tourist));
    await tester.tap(find.text('Entertainment'));
    await tester.pump();
    final place = irbid.placesIn(PlaceCategory.entertainment).first;
    expect(tester.getTopLeft(find.byType(PlaceRow).first).dx, 10);
    expect(find.text(place.name.en), findsOneWidget);

    await _push(tester, PlaceScreen(place: place, governorate: irbid));
    await _scrollTo(tester, find.text('Show the name in Arabic'));
    await tester.tap(find.text('Show the name in Arabic'));
    await tester.pump();
    await tester.pump();
    final top = tester.getTopLeft(find.byType(BottomSheet)).dy;
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(BottomSheet)).dy, top);
  });

  testWidgets('split screen shows the search field and the start of a place', (tester) async {
    const size = Size(360, 395);
    await _open(tester, language: 'en', size: size);
    expect(tester.getBottomLeft(find.byType(TextField)).dy, lessThan(size.height - 40));
    final (petra, maan) = bundledPlaces.find('petra')!;
    await _push(tester, PlaceScreen(place: petra, governorate: maan));
    final about = tester.getTopLeft(find.text(petra.about.en)).dy;
    expect(about, lessThan(tester.getTopLeft(find.text('Open in maps')).dy - 20));
    await _pop(tester);

    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final (mosque, amman) = bundledPlaces.find('grand-husseini-mosque')!;
    await _push(tester, PlaceScreen(place: mosque, governorate: amman));
    expect(tester.getTopLeft(find.text(mosque.name.en).first).dy, greaterThan(50));
  });

  testWidgets('page down scrolls every screen', (tester) async {
    await _open(tester, language: 'en');
    Future<void> check() async {
      final position = tester.state<ScrollableState>(_verticalList).position;
      await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
      await tester.pumpAndSettle();
      expect(position.pixels, greaterThan(0));
    }

    await check();
    for (final screen in [
      const SettingsScreen(),
      GovernorateScreen(governorate: irbid),
      PlaceScreen(place: irbid.places.first, governorate: irbid),
    ]) {
      await _push(tester, screen);
      await check();
      await _pop(tester);
    }
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('click with a shaky mouse opens a governorate', (tester) async {
    await _open(tester, language: 'en');
    final name = find.text(irbid.name.en);
    await tester.ensureVisible(name);
    await tester.pumpAndSettle();
    final mouse = await tester.startGesture(tester.getCenter(name), kind: PointerDeviceKind.mouse);
    await mouse.moveBy(const Offset(0, 3));
    await mouse.up();
    await tester.pumpAndSettle();
    expect(find.byType(GovernorateScreen), findsOneWidget);
  });

  testWidgets('saved places can be dragged with a mouse', (tester) async {
    await _open(
      tester,
      language: 'en',
      stored: {
        'savedPlaces': [for (final place in irbid.places) place.id],
      },
    );
    final first = find.text(irbid.places.first.name.en);
    await tester.ensureVisible(first);
    await tester.pumpAndSettle();
    final before = tester.getTopLeft(first).dx;
    await tester.drag(first, const Offset(-120, 0), kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(first).dx, lessThan(before));
  });

  testWidgets('search field and text size slider have a name', (tester) async {
    final semantics = tester.ensureSemantics();
    await _open(tester, language: 'en');
    await tester.enterText(find.byType(TextField), 'castle');
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel(RegExp('Search places')), findsOneWidget);
    await _push(tester, const SettingsScreen());
    expect(tester.getSemantics(find.byType(Slider)).label, contains('Text size'));
    semantics.dispose();
  });

  testWidgets('category opens its own tab', (tester) async {
    await _open(tester, language: 'en');
    final last = PlaceCategory.values.last;
    await _push(tester, PlacesScreen(governorate: irbid, initialCategory: last));
    expect(find.text(irbid.placesIn(last).first.name.en), findsOneWidget);
  });

  testWidgets('reset settings', (tester) async {
    final settings = await _open(tester, language: 'en', stored: {'theme': 'dark'});
    await _push(tester, const SettingsScreen());
    final row = find.text('Reset settings');
    await _scrollTo(tester, row);
    await tester.tap(row);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(settings.themeMode, ThemeMode.dark);
    await tester.tap(row);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Reset settings'));
    await tester.pumpAndSettle();
    expect(settings.themeMode, ThemeMode.system);
  });

  testWidgets('reduce motion removes page transitions', (tester) async {
    await _open(tester, language: 'en', stored: {'reduceMotion': true});
    await tester.tap(find.byTooltip('Settings'));
    await tester.pump();
    final route = ModalRoute.of(tester.element(find.byType(SettingsScreen)))!;
    expect(route.transitionDuration, Duration.zero);
  }, variant: TargetPlatformVariant.all());

  testWidgets('iOS swipe back', (tester) async {
    for (final reduce in [false, true]) {
      await _open(tester, language: 'en', stored: {'reduceMotion': reduce});
      await _push(tester, GovernorateScreen(governorate: irbid));
      await tester.flingFrom(const Offset(4, 500), const Offset(300, 0), 1200);
      await tester.pumpAndSettle();
      expect(find.byType(GovernorateScreen), findsNothing, reason: 'reduce motion: $reduce');
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('settings rows are separate semantics nodes', (tester) async {
    final semantics = tester.ensureSemantics();
    await _open(tester, language: 'en');
    await _push(tester, const SettingsScreen());
    await _scrollTo(tester, find.text('Emergency: 911'));
    final heading = tester.getSemantics(find.text('Travel'));
    expect(heading.label, 'Travel');
    expect(heading, isNot(isSemantics(hasTapAction: true)));
    final call = tester.getSemantics(find.text('Emergency: 911'));
    expect(call.label, startsWith('Emergency: 911'));
    expect(call, isSemantics(hasTapAction: true));
    semantics.dispose();
  });

  testWidgets('collapsed title does not overlap the back button in landscape', (tester) async {
    for (final language in ['ar', 'en']) {
      await _open(tester, language: language, size: _sideways);
      await _push(tester, GovernorateScreen(governorate: irbid));
      await _scrollThrough(tester);
      final title = tester.getRect(find.text(irbid.name.forLanguage(language)).last);
      final back = tester.getRect(find.byIcon(Icons.arrow_back_rounded).last);
      expect(title.overlaps(back.inflate(8)), isFalse, reason: language);
    }
  });

  testWidgets('titles do not overlap the buttons at 200% text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final language in ['ar', 'en']) {
      await _open(tester, language: language, size: _smallPhone);
      expect(
        tester
            .getTopLeft(find.text(language == 'ar' ? 'أهلًا بك في الأردن' : 'Welcome to Jordan'))
            .dy,
        greaterThan(50),
      );
      for (final governorate in governorates) {
        for (final place in governorate.places) {
          await _push(tester, PlaceScreen(place: place, governorate: governorate));
          final name = find.text(place.name.forLanguage(language)).first;
          expect(tester.getTopLeft(name).dy, greaterThan(50), reason: place.id);
          await _pop(tester);
        }
      }
    }
  }, timeout: const Timeout(Duration(minutes: 5)));

  testWidgets('search', (tester) async {
    await _open(tester, language: 'ar');
    await tester.enterText(find.byType(TextField), irbid.places.first.name.ar);
    await tester.pumpAndSettle();
    expect(find.byType(PlaceRow), findsWidgets);
    await tester.enterText(find.byType(TextField), 'ققققق');
    await tester.pumpAndSettle();
    expect(find.byType(PlaceRow), findsNothing);
    expect(find.text('لا نتائج عن «ققققق»'), findsOneWidget);
    await tester.tap(find.byTooltip('مسح البحث'));
    await tester.pumpAndSettle();
    expect(find.text('الشمال'), findsOneWidget);
  });

  testWidgets('list does not jump when search gets or loses focus', (tester) async {
    await _open(tester, language: 'en');
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -420));
    await tester.pumpAndSettle();
    double position() => tester.getTopLeft(find.text('The centre')).dy;
    final before = position();
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(position(), moreOrLessEquals(before, epsilon: 1));
    final finger = await tester.startGesture(const Offset(195, 600));
    await finger.moveBy(const Offset(0, -30));
    await tester.pump();
    final dragging = position();
    await finger.moveBy(const Offset(0, -60));
    await tester.pump();
    expect(position(), moreOrLessEquals(dragging - 60, epsilon: 1));
    await finger.up();
  });

  testWidgets('keyboard does not cover the search field', (tester) async {
    for (final (size, keyboard) in [
      (const Size(360, 640), 290.0),
      (_smallPhone, 253.0),
      (const Size(844, 390), 200.0),
    ]) {
      await _open(tester, language: 'en', size: size);
      final field = find.byType(TextField);
      await tester.tap(field);
      await tester.pump();
      for (var height = keyboard / 5; height <= keyboard; height += keyboard / 5) {
        tester.view.viewInsets = FakeViewPadding(bottom: height);
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(tester.getBottomLeft(field).dy, lessThan(size.height - keyboard), reason: '$size');
      await tester.enterText(field, 'castle');
      await tester.pumpAndSettle();
      final row = tester.getTopLeft(find.byType(PlaceRow).first).dy;
      expect(row, greaterThan(tester.getBottomLeft(field).dy), reason: '$size');
      await tester.enterText(field, '');
      await tester.pumpAndSettle();
      expect(tester.getBottomLeft(field).dy, lessThan(size.height - keyboard), reason: '$size');
      tester.view.resetViewInsets();
    }
  });

  testWidgets('hiding the keyboard expands the header again', (tester) async {
    await _open(tester, language: 'en');
    await tester.tap(find.byType(TextField));
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(FlexibleSpaceBarSettings)).height, 400);
  });

  testWidgets('header stays collapsed while searching', (tester) async {
    await _open(tester, language: 'en');
    tester.view
      ..devicePixelRatio = 2.625
      ..physicalSize = const Size(1080, 2400);
    await tester.enterText(find.byType(TextField), 'castle');
    await tester.pumpAndSettle();
    final welcome = find.ancestor(
      of: find.text('Welcome to Jordan'),
      matching: find.byType(Opacity),
    );
    expect(tester.widget<Opacity>(welcome.first).opacity, 0);
  });

  testWidgets('headings are separate semantics nodes', (tester) async {
    final semantics = tester.ensureSemantics();
    await _open(tester, language: 'en');
    await _scrollTo(tester, find.text('The north'));
    expect(tester.getSemantics(find.text('The north')).label, 'The north');
    semantics.dispose();
  });

  testWidgets('clear button follows the text', (tester) async {
    await _open(tester, language: 'en');
    for (final (text, clears) in [(' ', 1), ('p', 1), (' ', 1), ('', 0)]) {
      await tester.enterText(find.byType(TextField), text);
      await tester.pumpAndSettle();
      expect(find.byTooltip('Clear search'), findsNWidgets(clears));
    }
  });

  testWidgets('names do not break inside a word at large text sizes', (tester) async {
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final scale in [1.3, 2.0]) {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      await tester.pumpWidget(const SizedBox());
      await _open(tester, size: _smallPhone);
      _expectWholeWords(tester, find.text('English'));
      _expectWholeWords(tester, find.text('العربية'));

      await tester.pumpWidget(const SizedBox());
      // Tall enough to build every row.
      await _open(tester, language: 'en', size: Size(_smallPhone.width, 4000));
      for (final governorate in governorates) {
        for (final category in PlaceCategory.values) {
          await _push(tester, PlacesScreen(governorate: governorate, initialCategory: category));
          for (final place in governorate.placesIn(category)) {
            _expectWholeWords(tester, find.text(place.name.en));
          }
          await _pop(tester);
        }
      }
    }
  });

  testWidgets('category names do not break inside a word', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _open(tester, language: 'en', size: _smallPhone);
    await _push(tester, GovernorateScreen(governorate: irbid));
    _expectWholeWords(tester, find.text('Entertainment', skipOffstage: false));
  });

  testWidgets('back clears the search', (tester) async {
    await _open(tester, language: 'en');
    await tester.enterText(find.byType(TextField), 'castle');
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(PlaceRow), findsNothing);
    expect(find.text('Welcome to Jordan'), findsOneWidget);
  });

  testWidgets('search results start at the top', (tester) async {
    await _open(tester, language: 'en');
    await _scrollThrough(tester);
    for (final query in ['castle', 'karak castle']) {
      await tester.enterText(find.byType(TextField), query);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.byType(PlaceRow).first).dy, lessThan(200));
    }
  });

  testWidgets('change language and theme', (tester) async {
    final settings = await _open(tester, language: 'en');
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(find.text('الإعدادات'), findsOneWidget);
    await tester.tap(find.text('داكن'));
    await tester.pumpAndSettle();
    expect(settings.themeMode, ThemeMode.dark);
    expect(Theme.of(tester.element(find.byType(SettingsScreen))).brightness, Brightness.dark);
  });

  testWidgets('undo removing saved places', (tester) async {
    final id = irbid.places.first.id;
    final settings = await _open(
      tester,
      language: 'en',
      stored: {
        'savedPlaces': [id],
      },
    );
    await _push(tester, const SettingsScreen());
    await _scrollTo(tester, find.text('Remove all saved places'));
    await tester.tap(find.text('Remove all saved places'));
    await tester.pumpAndSettle();
    expect(settings.savedPlaces, isEmpty);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(settings.savedPlaces, [id]);
  });

  testWidgets('Arabic name sheet', (tester) async {
    final semantics = tester.ensureSemantics();
    await _open(tester, language: 'en');
    final place = irbid.places.first;
    await _push(tester, PlaceScreen(place: place, governorate: irbid));
    final button = find.text('Show the name in Arabic');
    await _scrollTo(tester, button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.text(place.name.ar)).getSemanticsData().locale,
      const Locale('ar'),
    );
    expect(tester.platformDispatcher.applicationLocale, const Locale('en'));
    semantics.dispose();
  });

  group('no overflow', () {
    for (final language in ['ar', 'en']) {
      for (final (label, size, scale) in [
        ('phone', _phone, 1.0),
        ('small phone, large text', _smallPhone, 1.5),
        ('tablet', _tablet, 1.0),
        ('landscape', _sideways, 1.0),
      ]) {
        testWidgets('$language $label', (tester) async {
          final stored = {'textScale': scale};
          await _open(tester, size: size, stored: stored);
          await _open(tester, language: language, size: size, stored: stored);
          final home = tester.element(find.byType(HomeScreen));
          expect(MediaQuery.textScalerOf(home), TextScaler.linear(scale));
          await _scrollThrough(tester);
          Future<void> check(Widget screen) async {
            await _push(tester, screen);
            await _scrollThrough(tester);
            await _pop(tester);
          }

          await check(const SettingsScreen());
          for (final governorate in governorates) {
            await check(GovernorateScreen(governorate: governorate));
            for (final category in PlaceCategory.values) {
              await check(PlacesScreen(governorate: governorate, initialCategory: category));
              final place = governorate.placesIn(category).firstOrNull;
              if (place != null) {
                await check(PlaceScreen(place: place, governorate: governorate));
              }
            }
          }
        }, timeout: const Timeout(Duration(minutes: 5)));
      }
    }
  });

  group('accessibility', () {
    for (final theme in ['light', 'dark']) {
      for (final language in ['ar', 'en']) {
        testWidgets('$language $theme', (tester) async {
          final semantics = tester.ensureSemantics();
          await _open(tester, language: language, stored: {'theme': theme});
          Future<void> check() async {
            await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
            await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
            await expectLater(tester, meetsGuideline(textContrastGuideline));
          }

          await check();
          for (final screen in [
            const SettingsScreen(),
            for (final governorate in governorates) ...[
              GovernorateScreen(governorate: governorate),
              PlacesScreen(governorate: governorate, initialCategory: PlaceCategory.tourist),
              PlaceScreen(place: governorate.places.first, governorate: governorate),
            ],
            for (final category in PlaceCategory.values.where(
              (category) => category.isService,
            )) ...[
              PlacesScreen(governorate: irbid, initialCategory: category),
              PlaceScreen(place: irbid.placesIn(category).first, governorate: irbid),
            ],
          ]) {
            await _push(tester, screen);
            await check();
            await _pop(tester);
          }
          await tester.pumpWidget(const SizedBox());
          await _open(
            tester,
            language: language,
            stored: {'theme': theme},
            geolocator: FakeGeolocator(enabled: false),
          );
          await _push(tester, GovernorateScreen(governorate: irbid));
          expect(find.byIcon(Icons.my_location_rounded), findsOneWidget);
          await check();
          semantics.dispose();
        });
      }
    }
  });
}
