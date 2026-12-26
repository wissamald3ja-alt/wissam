import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:masar_jordan/data/catalog_controller.dart';
import 'package:masar_jordan/data/governorates.dart';
import 'package:masar_jordan/data/services.dart';
import 'package:masar_jordan/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'service_rows.dart';

void main() {
  Governorate loaded(String id) =>
      withServices(governorates.firstWhere((governorate) => governorate.id == id), serviceRows);

  List<String> idsIn(String governorate, PlaceCategory category) => [
    for (final place in loaded(governorate).placesIn(category)) place.id,
  ];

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
      List<Place> sights(Governorate governorate) => [
        for (final place in governorate.places)
          if (!place.category.isService) place,
      ];
      expect(sights(loaded(governorate.id)), sights(governorate), reason: governorate.id);
    }
  });

  group('catalog', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('finds loaded services and keeps replaced ones for saved places', () async {
      final catalog = CatalogController(fetch: () async => serviceRows);
      await catalog.load();
      expect(catalog.findPlace('car-rental-2')?.$2.id, 'jerash');
      expect(catalog.findPlace('avis-aqaba'), isNotNull);
      expect(catalog.findPlace('al-bashir-hospital'), isNotNull);
      expect(catalog.searchPlaces('صيدلية بوابة المطار').first.$1.id, 'medical-center-5');
    });

    test('shows the last download without a connection', () async {
      await CatalogController(fetch: () async => serviceRows).load();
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
      final catalog = CatalogController(fetch: () async => serviceRows);
      await catalog.load();
      expect(catalog.findPlace('car-rental-2'), isNotNull);
    });
  });
}
