import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masar_jordan/app.dart';
import 'package:masar_jordan/data/governorates.dart';
import 'package:masar_jordan/data/photo_credits.dart';
import 'package:masar_jordan/data/place_ids.dart';
import 'package:masar_jordan/data/stored_photos.dart';
import 'package:masar_jordan/models/models.dart';
import 'package:masar_jordan/widgets/jordan_map.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final places = [
    for (final governorate in governorates)
      for (final place in governorate.places) (place, governorate),
  ];

  test('has 12 governorates, 4 per region', () {
    expect(governorates.map((g) => g.id).toSet(), hasLength(12));
    for (final region in Region.values) {
      expect(governorates.where((g) => g.region == region), hasLength(4), reason: region.name);
    }
  });

  test('every governorate has places in every category', () {
    for (final governorate in governorates) {
      for (final category in PlaceCategory.values) {
        // Some have no office with a reliable source. The app offers a map search instead.
        if (category == PlaceCategory.carRental) continue;
        expect(governorate.placesIn(category), isNotEmpty, reason: '${governorate.id} $category');
      }
    }
  });

  test('every governorate has a map outline', () {
    for (final governorate in governorates) {
      expect(MapPaths.outlines, contains(governorate.id));
    }
  });

  test('governorate colours have enough contrast with white', () {
    for (final governorate in governorates) {
      final contrast = 1.05 / (governorate.tone.computeLuminance() + 0.05);
      expect(contrast, greaterThanOrEqualTo(4.5), reason: governorate.id);
    }
  });

  test('place ids are unique', () {
    final ids = [for (final (place, _) in places) place.id];
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('places are inside their governorate', () {
    for (final (place, governorate) in places) {
      final outline = MapPaths.outlines[governorate.id]!;
      final point = MapPaths.project(place.lat, place.lng);
      // The outlines are simplified, so allow 8 km.
      final near = [
        for (var dx = -20.0; dx <= 20; dx += 5)
          for (var dy = -20.0; dy <= 20; dy += 5) point.translate(dx, dy),
      ].any(outline.contains);
      expect(near, isTrue, reason: '${place.id} is not in ${governorate.id}');
    }
  });

  test('main towns are inside their governorate', () {
    for (final governorate in governorates) {
      final outline = MapPaths.outlines[governorate.id]!;
      final town = MapPaths.project(governorate.lat, governorate.lng);
      expect(outline.contains(town), isTrue, reason: governorate.id);
    }
  });

  test('visit lengths are valid', () {
    for (final (place, _) in places.where((entry) => !entry.$1.category.isService)) {
      expect(place.minHours, greaterThan(0), reason: place.id);
      expect(place.maxHours, greaterThanOrEqualTo(place.minHours!), reason: place.id);
    }
  });

  test('only services leave out the season and visit length', () {
    for (final (place, _) in places) {
      expect(place.season == null, place.category.isService, reason: place.id);
      expect(place.minHours == null, place.category.isService, reason: place.id);
    }
  });

  test('phone numbers can be dialled', () {
    for (final (place, _) in places) {
      for (final phone in place.phones) {
        expect(phone, matches(RegExp(r'^0\d{1,2} \d{3} \d{4}$')), reason: place.id);
      }
    }
  });

  test('texts are filled in and in the right script', () {
    final latin = RegExp('[A-Za-z]');
    final arabic = RegExp('[\u0600-\u06FF]');
    final texts = [
      for (final g in governorates) ...[
        (g.id, g.name),
        (g.id, g.tagline),
        (g.id, g.about),
        (g.id, g.bestSeason),
      ],
      for (final (p, _) in places) ...[
        (p.id, p.name),
        (p.id, p.summary),
        (p.id, p.about),
        if (p.tip case final tip?) (p.id, tip),
        if (p.season case final season?) (p.id, season),
      ],
    ];
    for (final (id, text) in texts) {
      expect(text.en.trim(), isNotEmpty, reason: id);
      expect(text.ar, matches(arabic), reason: id);
      expect(text.ar, isNot(matches(latin)), reason: '$id: ${text.ar}');
      expect(text.en, isNot(matches(arabic)), reason: '$id: ${text.en}');
    }
  });

  test('photos are bundled and have a credit', () async {
    final assets = [
      'assets/photos/home.jpg',
      'assets/photos/siq.jpg',
      for (final governorate in governorates) governorate.photo,
      for (final (place, _) in places) ?place.photo,
    ];
    for (final asset in assets) {
      expect((await rootBundle.load(asset)).lengthInBytes, greaterThan(0), reason: asset);
      final credit = photoCreditFor(asset);
      expect(credit, isNotNull, reason: asset);
      expect(credit!.author, isNotEmpty, reason: asset);
      expect(credit.license, isNotEmpty, reason: asset);
    }
    expect(photoCredits, hasLength(assets.length));
  });

  test('stored photos belong to a place and have a credit', () {
    final ids = {for (final (place, _) in places) place.id};
    for (final credit in storedPhotoCredits) {
      final name = credit.asset.split('/').last.replaceFirst('.jpg', '');
      // Places with a row have a number.
      if (int.tryParse(name) == null) {
        expect(ids, contains(name));
        expect(placeIds.values, isNot(contains(name)));
      }
      expect(credit.title, isNotEmpty, reason: name);
      expect(credit.author, isNotEmpty, reason: name);
      expect(Uri.parse(credit.source).host, 'commons.wikimedia.org', reason: name);
    }
    expect({
      for (final credit in storedPhotoCredits) credit.asset,
    }, hasLength(storedPhotoCredits.length));
  });

  test('font licence is bundled', () async {
    expect(await rootBundle.loadString('assets/fonts/OFL.txt'), contains('SIL Open Font License'));
  });

  test('credits link to the licence', () {
    final urls = {
      for (final credit in [...photoCredits, ...storedPhotoCredits])
        credit.license: credit.licenseUrl,
    };
    expect(urls['CC BY-SA 3.0'], 'https://creativecommons.org/licenses/by-sa/3.0/');
    expect(urls['CC BY 3.0 de'], 'https://creativecommons.org/licenses/by/3.0/de/');
    expect(urls['CC0'], 'https://creativecommons.org/publicdomain/zero/1.0/');
    expect(urls['Public domain'], 'https://creativecommons.org/publicdomain/mark/1.0/');
  });

  test('appVersion matches pubspec.yaml', () {
    expect(File('pubspec.yaml').readAsStringSync(), contains('version: $appVersion+'));
  });

  group('search', () {
    List<String> ids(String query) => [
      for (final (place, _) in bundledPlaces.search(query)) place.id,
    ];

    test('finds places in both languages', () {
      for (final (place, _) in places) {
        expect(ids(place.name.en), contains(place.id));
        expect(ids(place.name.ar), contains(place.id));
      }
    });

    test('ranks the exact name first', () {
      expect(ids('petra').first, 'petra');
      expect(ids('البتراء').first, 'petra');
    });

    test('ignores case, hamzas and diacritics', () {
      expect(normalise('Umm el-Jimal'), normalise('umm el jimal'));
      expect(normalise('أمّ قيس'), normalise('ام قيس'));
      expect(normalise('قلعة'), normalise('قلعه'));
      expect(normalise("Ma'an"), normalise('Ma’an'));
      expect(ids('\u200Fالبتراء').first, 'petra');
    });

    test('ignores brackets and a final hamza', () {
      expect(ids('ام قيس جدارا'), contains('umm-qais'));
      expect(ids('Petra?').first, 'petra');
      expect(ids('البترا').first, 'petra');
      expect(ids('البترا الصغيرة'), contains('little-petra'));
      expect(ids('بتراء'), contains('petra'));
    });

    test('ignores spelling variants', () {
      expect(ids('حدائق الملك عبدالله'), contains('king-abdullah-ii-gardens-irbid'));
      expect(ids('حدائق الملك عبد الله'), contains('king-abdullah-ii-gardens-irbid'));
      expect(ids('cafes'), contains('rainbow-street'));
      expect(ids('Kerak castle').first, 'karak-castle');
      expect(ids('As-Salt').first, 'as-salt-old-town');
      expect(ids('Umm el-Jimal').first, 'umm-al-jimal');
      expect(ids('Umm el-'), contains('umm-al-jimal'));
    });

    test('words can be apart and in any order', () {
      expect(ids('Aqaba beach'), contains('aqaba-south-beach'));
      expect(ids('museum jerash'), isNotEmpty);
      expect(ids('شاطئ العقبة'), contains('aqaba-south-beach'));
    });

    test('ranks whole words above parts of words', () {
      expect(ids('رم').first, startsWith('wadi-rum'));
      expect(ids('rum').first, startsWith('wadi-rum'));
    });

    test('finds places by governorate', () {
      final karak = ids('Karak');
      expect(ids('Karak governorate'), containsAll(['karak-castle', 'lots-cave']));
      expect(ids('محافظة الكرك'), hasLength(karak.length));
      expect(ids('العاصمة'), contains('amman-citadel'));
    });

    test('returns nothing for blank or unknown queries', () {
      expect(ids('   '), isEmpty);
      expect(ids('xyzzy'), isEmpty);
    });
  });
}
