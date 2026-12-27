import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/models.dart';
import 'governorates.dart';
import 'place_ids.dart';
import 'stored_photos.dart';
import 'supabase_config.dart';

/// Rows of the Supabase tables, by table name.
typedef DatabaseRows = Map<String, dynamic>;

const _governorateTable = 'governorates';
const _placeTable = 'places';
const _medicalTable = 'medical_centers';
const _carRentalTable = 'car_rentals';
const _photoTable = 'place_images';

/// The most places of one category in a governorate.
const maxPerCategory = 5;

/// App ids of the governorates, by governorate_id.
const _governorateIds = {
  1: 'amman',
  2: 'irbid',
  3: 'zarqa',
  4: 'balqa',
  5: 'mafraq',
  6: 'jerash',
  7: 'ajloun',
  8: 'madaba',
  9: 'karak',
  10: 'tafilah',
  11: 'maan',
  12: 'aqaba',
};

/// By category_id.
const _categories = {
  1: PlaceCategory.tourist,
  2: PlaceCategory.entertainment,
  11: PlaceCategory.nature,
  12: PlaceCategory.antiquities,
  13: PlaceCategory.dams,
  14: PlaceCategory.culture,
};

/// For rows without an English description, like [_medicalTypes].
const _sightTypes = {
  PlaceCategory.tourist: 'Tourist site',
  PlaceCategory.entertainment: 'Leisure',
  PlaceCategory.nature: 'Nature site',
  PlaceCategory.antiquities: 'Historic site',
  PlaceCategory.dams: 'Dam',
  PlaceCategory.culture: 'Culture and heritage',
};

const _medicalTypes = {
  'hospital': LocalText(ar: 'مستشفى', en: 'Hospital'),
  'clinic': LocalText(ar: 'عيادة', en: 'Clinic'),
  'pharmacy': LocalText(ar: 'صيدلية', en: 'Pharmacy'),
  'medical_supplies': LocalText(ar: 'مستلزمات طبية', en: 'Medical supplies'),
};

Future<DatabaseRows> fetchRows() async {
  if (supabasePublishableKey.isEmpty) {
    throw StateError('Add the publishable key to lib/data/supabase_config.dart');
  }
  await Supabase.initialize(url: supabaseUrl, publishableKey: supabasePublishableKey);
  final client = Supabase.instance.client;
  final (governorates, places, medical, carRentals) = await (
    client.from(_governorateTable).select().order('governorate_id'),
    client
        .from(_placeTable)
        .select('*, $_photoTable(image_url, is_primary, display_order)')
        .eq('is_active', true)
        .order('place_id'),
    client.from(_medicalTable).select().order('medical_center_id'),
    client.from(_carRentalTable).select().order('car_rental_id'),
  ).wait;
  return {
    _governorateTable: governorates,
    _placeTable: places,
    _medicalTable: medical,
    _carRentalTable: carRentals,
  };
}

/// Replaces the name, position and places of a bundled governorate with the ones in [rows].
///
/// Bundled sights stay if they are not in [placeIds]. Bundled car rental offices stay where there
/// are no rows, and bundled hospitals stay where the rows have no hospital.
///
/// A category has at most [maxPerCategory] places. Rows go before bundled sights, and hospitals
/// before other medical centres.
Governorate withRows(Governorate bundled, DatabaseRows rows) {
  List<Map<String, dynamic>> rowsOf(String table) => [
    // A download from an older version of the app may lack a table.
    for (final row in (rows[table] as List? ?? const []).cast<Map<String, dynamic>>())
      if (_governorateIds[row['governorate_id']] == bundled.id) row,
  ];
  final governorate = _governorate(bundled, rowsOf(_governorateTable).firstOrNull);
  final medical = rowsOf(_medicalTable);
  final carRentals = rowsOf(_carRentalTable);
  final hospitals = medical.where(_isHospital).toList();
  return governorate.copyWith(
    places: [
      ..._sights(governorate, rowsOf(_placeTable), hasRows: rows[_placeTable]?.isNotEmpty ?? false),
      ...[
        if (hospitals.isEmpty) ...governorate.placesIn(PlaceCategory.medical),
        for (final row in [...hospitals, ...medical.where((row) => !_isHospital(row))])
          _medicalCentre(row, governorate),
      ].take(maxPerCategory),
      ...[
        if (carRentals.isEmpty) ...governorate.placesIn(PlaceCategory.carRental),
        for (final row in carRentals) _carRental(row, governorate),
      ].take(maxPerCategory),
    ],
  );
}

/// Bundled sights keep their order. The other rows come after them.
List<Place> _sights(
  Governorate governorate,
  List<Map<String, dynamic>> rows, {
  required bool hasRows,
}) {
  final rowsById = {for (final row in rows) _sightId(row): row};
  final bundled = governorate.places.where((place) => !place.category.isService);
  final bundledIds = {for (final place in bundled) place.id};
  final sights = [
    for (final place in bundled)
      if (rowsById[place.id] case final row?)
        _sight(row, governorate)
      else if (!hasRows || !placeIds.containsValue(place.id))
        if (storedPhotoUrl(place.id) case final url?) place.withPhotoUrl(url) else place,
    for (final MapEntry(key: id, value: row) in rowsById.entries)
      if (!bundledIds.contains(id)) _sight(row, governorate),
  ];
  final shown = <Place>{};
  for (final category in PlaceCategory.values) {
    final all = sights.where((place) => place.category == category);
    shown.addAll(
      [
        ...all.where((place) => rowsById.containsKey(place.id)),
        ...all.where((place) => !rowsById.containsKey(place.id)),
      ].take(maxPerCategory),
    );
  }
  return sights.where(shown.contains).toList();
}

String _sightId(Map<String, dynamic> row) =>
    placeIds[row['place_id']] ?? 'place-${row['place_id']}';

/// Takes what the row lacks from the bundled place, if there is one.
Place _sight(Map<String, dynamic> row, Governorate governorate) {
  final id = _sightId(row);
  final bundled = bundledPlaces.find(id)?.$1;
  final name = row['name_ar'] as String;
  final description = _text(row['description_ar']);
  final descriptionEn = _text(row['description_en']);
  final address = _text(row['address_ar']);
  final category = _categories[row['category_id']] ?? bundled?.category ?? PlaceCategory.tourist;
  return Place.loaded(
    id: id,
    category: category,
    name: LocalText(ar: name, en: _text(row['name_en']) ?? bundled?.name.en ?? name),
    summary:
        bundled?.summary ??
        LocalText(
          ar: description ?? address ?? governorate.name.ar,
          en: descriptionEn ?? '${_sightTypes[category]} in ${governorate.name.en}',
        ),
    about: LocalText(
      ar: description ?? bundled?.about.ar ?? '',
      en: descriptionEn ?? bundled?.about.en ?? '',
    ),
    tip: bundled?.tip,
    season: bundled?.season,
    minHours: bundled?.minHours,
    maxHours: bundled?.maxHours,
    address: address,
    hours: _hours(row),
    phones: _phones(row),
    // The bundled coordinates were checked. Those in the table can be a kilometre off.
    lat: bundled?.lat ?? _number(row['latitude']) ?? governorate.lat,
    lng: bundled?.lng ?? _number(row['longitude']) ?? governorate.lng,
    approximate: bundled?.approximate ?? true,
    findByName: bundled == null,
    hasPhoto: bundled?.hasPhoto ?? false,
    photoUrl: _photoUrl(row),
  );
}

/// The primary photo, or else the first in display order.
String? _photoUrl(Map<String, dynamic> row) {
  int rank(Map<String, dynamic> photo) =>
      photo['is_primary'] == true ? -1 : photo['display_order'] as int? ?? 0;
  final photos = (row[_photoTable] as List? ?? const []).cast<Map<String, dynamic>>().toList()
    ..sort((a, b) => rank(a).compareTo(rank(b)));
  return _text(photos.firstOrNull?['image_url']);
}

Governorate _governorate(Governorate bundled, Map<String, dynamic>? row) => bundled.copyWith(
  name: LocalText(
    ar: _text(row?['name_ar']) ?? bundled.name.ar,
    en: _text(row?['name_en']) ?? bundled.name.en,
  ),
  lat: _number(row?['center_lat']),
  lng: _number(row?['center_lng']),
);

bool _isHospital(Map<String, dynamic> row) =>
    row['center_type'] == 'hospital' || (row['name_ar'] as String).contains('مستشفى');

Place _medicalCentre(Map<String, dynamic> row, Governorate governorate) => _service(
  row,
  governorate,
  id: 'medical-center-${row['medical_center_id']}',
  category: PlaceCategory.medical,
  type: _medicalTypes[row['center_type']] ?? const LocalText(ar: 'مركز طبي', en: 'Medical centre'),
);

Place _carRental(Map<String, dynamic> row, Governorate governorate) => _service(
  row,
  governorate,
  id: 'car-rental-${row['car_rental_id']}',
  category: PlaceCategory.carRental,
  type: const LocalText(ar: 'تأجير سيارات', en: 'Car rental'),
);

Place _service(
  Map<String, dynamic> row,
  Governorate governorate, {
  required String id,
  required PlaceCategory category,
  required LocalText type,
}) {
  final name = row['name_ar'] as String;
  final address = _text(row['address_ar']);
  return Place.service(
    id: id,
    category: category,
    name: LocalText(ar: name, en: _text(row['name_en']) ?? name),
    summary: LocalText(
      ar: address ?? '${type.ar} في ${governorate.name.ar}',
      en: '${type.en} in ${governorate.name.en}',
    ),
    about: LocalText(ar: _text(row['description_ar']) ?? '', en: ''),
    address: address,
    hours: _hours(row),
    phones: _phones(row),
    lat: _number(row['latitude']) ?? governorate.lat,
    lng: _number(row['longitude']) ?? governorate.lng,
    // The coordinates were not surveyed. Some are more than a kilometre off.
    approximate: true,
  );
}

LocalText? _hours(Map<String, dynamic> row) {
  final hours = _text(row['opening_hours']);
  if (row['is_open_24_hours'] == true || hours == '24 ساعة') {
    return const LocalText(ar: '24 ساعة', en: 'Open 24 hours');
  }
  return hours == null ? null : LocalText(ar: hours, en: hours);
}

List<String> _phones(Map<String, dynamic> row) => [
  for (final column in ['phone_number', 'secondary_phone'])
    if (_text(row[column]) case final phone?) _localPhone(phone),
];

double? _number(Object? value) => (value as num?)?.toDouble();

String? _text(Object? value) {
  final text = (value as String?)?.trim() ?? '';
  return text.isEmpty ? null : text;
}

/// '+962777356958' to '077 735 6958'. Leaves numbers in other formats alone.
String _localPhone(String phone) {
  final digits = phone.replaceAll(RegExp(r'\D'), '').replaceFirst(RegExp('^(?:00)?9620?'), '0');
  final parts = RegExp(r'^(07\d|0\d)(\d{3})(\d{4})$').firstMatch(digits);
  return parts == null ? phone : '${parts[1]} ${parts[2]} ${parts[3]}';
}
