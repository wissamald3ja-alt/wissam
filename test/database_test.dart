import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:masar_jordan/data/catalog_controller.dart';
import 'package:masar_jordan/data/database.dart';
import 'package:masar_jordan/data/governorates.dart';
import 'package:masar_jordan/data/place_ids.dart';
import 'package:masar_jordan/data/stored_photos.dart';
import 'package:masar_jordan/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'database_rows.dart';

void main() {
  Governorate loaded(String id) =>
      withRows(governorates.firstWhere((governorate) => governorate.id == id), databaseRows);

  List<String> idsIn(String governorate, PlaceCategory category) => [
    for (final place in loaded(governorate).placesIn(category)) place.id,
  ];

  test('governorates take their name and position from the rows', () {
    final tafilah = loaded('tafilah');
    expect(tafilah.name.en, 'Tafila');
    expect((tafilah.lat, tafilah.lng), (30.833806, 35.616051));
    final madaba = governorates.firstWhere((governorate) => governorate.id == 'madaba');
    expect(loaded('madaba').name.en, madaba.name.en);
    expect((loaded('madaba').lat, loaded('madaba').lng), (madaba.lat, madaba.lng));
  });

  test('downloads without the governorates table are read', () {
    final irbid = withRows(governorates.first, {...databaseRows}..remove('governorates'));
    expect(irbid.name.en, 'Irbid');
  });

  test('rows are read', () {
    final office = loaded('jerash').placesIn(PlaceCategory.carRental).single;
    expect(office.id, 'car-rental-2');
    expect(office.name.en, office.name.ar);
    expect(office.summary.ar, 'جرش');
    expect(office.summary.en, 'Car rental in Jerash');
    expect(office.phones, ['077 735 6958']);
    expect(office.hours, isNull);
    expect(office.lat, 32.2765);
  });

  test('missing values have fallbacks', () {
    final maan = governorates.firstWhere((governorate) => governorate.id == 'maan');
    final office = loaded('maan').placesIn(PlaceCategory.carRental).single;
    expect(office.about.ar, isEmpty);
    expect(office.address, isNull);
    expect(office.summary.ar, 'تأجير سيارات في معان');
    expect(office.phones, ['079 570 6050', '03 215 6666']);
    expect(office.hours!.ar, '8 صباحًا إلى 6 مساءً');
    expect((office.lat, office.lng), (maan.lat, maan.lng));
  });

  test('rows replace bundled services, hospitals first', () {
    expect(idsIn('amman', PlaceCategory.medical), ['medical-center-7', 'medical-center-6']);
    expect(idsIn('amman', PlaceCategory.carRental), ['car-rental-1']);
  });

  test('hospitals stay when there are more than five medical centres', () {
    final irbid = withRows(governorates.firstWhere((governorate) => governorate.id == 'irbid'), {
      'medical_centers': [
        for (var id = 1; id <= 5; id++)
          {'medical_center_id': id, 'governorate_id': 2, 'name_ar': 'صيدلية'},
      ],
    });
    final hospitals = governorates
        .firstWhere((governorate) => governorate.id == 'irbid')
        .placesIn(PlaceCategory.medical);
    final shown = irbid.placesIn(PlaceCategory.medical);
    expect(shown, hasLength(maxPerCategory));
    expect(shown.take(hospitals.length), hospitals);
  });

  test('bundled services stay where nothing replaces them', () {
    expect(idsIn('madaba', PlaceCategory.carRental), ['dead-sea-car-rental-madaba']);
    expect(idsIn('aqaba', PlaceCategory.medical), [
      'prince-hashim-military-hospital-aqaba',
      'aqaba-modern-hospital',
      'medical-center-5',
    ]);
  });

  test('other places are untouched', () {
    for (final governorate in governorates) {
      List<(String, String)> sights(Governorate governorate) => [
        for (final place in governorate.places)
          if (!place.category.isService) (place.id, place.about.ar),
      ];
      expect(sights(loaded(governorate.id)), sights(governorate), reason: governorate.id);
    }
  });

  group('places', () {
    List<Place> sights(String id) => withRows(
      governorates.firstWhere((governorate) => governorate.id == id),
      const {...databaseRows, 'places': placeRows},
    ).places.where((place) => !place.category.isService).toList();

    test('ids match bundled places', () {
      expect(placeIds.values.toSet(), hasLength(placeIds.length));
      for (final MapEntry(key: id, value: place) in placeIds.entries) {
        expect(bundledPlaces.find(place), isNotNull, reason: '$id');
      }
    });

    test('rows keep what only the app has', () {
      final castle = sights('aqaba').singleWhere((place) => place.id == 'aqaba-castle');
      final bundled = bundledPlaces.find('aqaba-castle')!.$1;
      expect(castle.about.ar, 'قلعة تاريخية شُيدت في العصر المملوكي.');
      expect(castle.about.en, bundled.about.en);
      expect(castle.name.en, bundled.name.en);
      expect(castle.photo, bundled.photo);
      expect(castle.season, same(bundled.season));
      expect((castle.lat, castle.lng), (bundled.lat, bundled.lng));
      expect(castle.findByName, isFalse);
    });

    test('rows add places', () {
      final mosque = sights('zarqa').last;
      expect(mosque.id, 'place-64');
      expect(mosque.summary.en, 'Tourist site in Zarqa');
      expect(mosque.hours!.en, 'Open 24 hours');
      expect(mosque.season, isNull);
      expect(mosque.showsPhoto, isFalse);
      expect(mosque.findByName, isTrue);
    });

    test('rows bring photos', () {
      final castle = sights('aqaba').singleWhere((place) => place.id == 'aqaba-castle');
      expect(castle.photoUrl, 'https://example.com/16.jpg');
      // Downloads from older versions of the app have no photos.
      expect(sights('karak').singleWhere((place) => place.id == 'mujib-dam').photoUrl, isNull);
    });

    test('bundled places without a row bring a stored photo', () {
      final monastery = sights('maan').singleWhere((place) => place.id == 'petra-ad-deir');
      expect(monastery.photoUrl, endsWith('/place-photos/petra-ad-deir.jpg'));
      expect(monastery.showsPhoto, isTrue);
      expect(monastery.season, isNotNull);
      expect(storedPhotoCreditFor(monastery.photoUrl)!.license, 'CC BY-SA 4.0');
      final kitchen = sights('maan').singleWhere((place) => place.id == 'petra-kitchen');
      expect(kitchen.photoUrl, isNull);
    });

    test('the primary photo comes first, then the display order', () {
      String? photoOf(List<Map<String, dynamic>> photos) =>
          withRows(governorates.firstWhere((governorate) => governorate.id == 'aqaba'), {
            'places': [
              {...placeRows.first, 'place_images': photos},
            ],
          }).places.singleWhere((place) => place.id == 'aqaba-castle').photoUrl;
      const second = {'image_url': 'second', 'is_primary': false, 'display_order': 2};
      const first = {'image_url': 'first', 'is_primary': false, 'display_order': 1};
      const primary = {'image_url': 'primary', 'is_primary': true, 'display_order': 3};
      expect(photoOf([second, first]), 'first');
      expect(photoOf([second, first, primary]), 'primary');
    });

    test('a category has at most five places, those with a row first', () {
      List<String> dams(int rows) => [
        for (final place in withRows(
          governorates.firstWhere((governorate) => governorate.id == 'balqa'),
          {
            'places': [
              for (var id = 1001; id <= 1000 + rows; id++)
                {'place_id': id, 'governorate_id': 4, 'category_id': 13, 'name_ar': 'سد'},
            ],
          },
        ).placesIn(PlaceCategory.dams))
          place.id,
      ];
      final bundled = [
        for (final place
            in governorates
                .firstWhere((governorate) => governorate.id == 'balqa')
                .placesIn(PlaceCategory.dams))
          place.id,
      ];
      expect(bundled, hasLength(3));
      expect(dams(4), [bundled.first, for (var id = 1001; id <= 1004; id++) 'place-$id']);
      expect(dams(6), [for (var id = 1001; id <= 1005; id++) 'place-$id']);
    });

    test('rows move places to another governorate', () {
      bool isDam(Place place) => place.id == 'mujib-dam';
      expect(sights('karak').where(isDam), hasLength(1));
      expect(sights('madaba').where(isDam), isEmpty);
    });

    test('bundled places without their row are gone', () {
      final ids = [for (final place in sights('jerash')) place.id];
      expect(ids, isNot(contains('dibeen-forest-reserve')));
      expect(ids, contains('souf'));
    });

    test('search finds the bundled name', () async {
      SharedPreferences.setMockInitialValues({});
      final catalog = CatalogController(
        fetch: () async => {
          'places': [
            {'place_id': 15, 'governorate_id': 11, 'name_ar': 'مدينة البتراء الأثرية'},
          ],
        },
      );
      await catalog.load();
      expect(catalog.searchPlaces('البتراء').first.$1.id, 'petra');
    });
  });

  group('catalog', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('finds loaded services and keeps replaced ones for saved places', () async {
      final catalog = CatalogController(fetch: () async => databaseRows);
      await catalog.load();
      expect(catalog.findPlace('car-rental-2')?.$2.id, 'jerash');
      expect(catalog.findPlace('avis-aqaba'), isNotNull);
      expect(catalog.findPlace('al-bashir-hospital'), isNotNull);
      expect(catalog.searchPlaces('صيدلية بوابة المطار').first.$1.id, 'medical-center-5');
    });

    test('shows the last download without a connection', () async {
      await CatalogController(fetch: () async => databaseRows).load();
      final offline = CatalogController(fetch: () => throw Exception('No connection'));
      await offline.load();
      expect(offline.findPlace('car-rental-2'), isNotNull);
    });

    test('shows the bundled places if nothing was ever loaded', () async {
      final catalog = CatalogController(fetch: () => throw Exception('No connection'));
      await catalog.load();
      expect(catalog.governorate('irbid'), same(governorates.first));
    });

    test('ignores a damaged download', () async {
      SharedPreferences.setMockInitialValues({
        'services': jsonEncode([1]),
      });
      final catalog = CatalogController(fetch: () async => databaseRows);
      await catalog.load();
      expect(catalog.findPlace('car-rental-2'), isNotNull);
    });
  });
}
