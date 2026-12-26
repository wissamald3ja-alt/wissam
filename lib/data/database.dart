import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/models.dart';
import 'supabase_config.dart';

/// Rows of the Supabase tables, by table name.
typedef DatabaseRows = Map<String, dynamic>;

const _governorateTable = 'governorates';
const _medicalTable = 'medical_centers';
const _carRentalTable = 'car_rentals';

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

/// The tables have no English descriptions, so these stand in for them.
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
  final (governorates, medical, carRentals) = await (
    client.from(_governorateTable).select().order('governorate_id'),
    client.from(_medicalTable).select().order('medical_center_id'),
    client.from(_carRentalTable).select().order('car_rental_id'),
  ).wait;
  return {_governorateTable: governorates, _medicalTable: medical, _carRentalTable: carRentals};
}

/// Replaces the name, position and services of a bundled governorate with the ones in [rows].
///
/// Bundled car rental offices stay where there are no rows, and bundled hospitals stay where the
/// rows have no hospital.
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
      for (final place in governorate.places)
        if (!place.category.isService) place,
      if (hospitals.isEmpty) ...governorate.placesIn(PlaceCategory.medical),
      for (final row in [...hospitals, ...medical.where((row) => !_isHospital(row))])
        _medicalCentre(row, governorate),
      if (carRentals.isEmpty) ...governorate.placesIn(PlaceCategory.carRental),
      for (final row in carRentals) _carRental(row, governorate),
    ],
  );
}

Governorate _governorate(Governorate bundled, Map<String, dynamic>? row) => bundled.copyWith(
  name: LocalText(
    ar: _text(row?['name_ar']) ?? bundled.name.ar,
    en: _text(row?['name_en']) ?? bundled.name.en,
  ),
  lat: (row?['center_lat'] as num?)?.toDouble(),
  lng: (row?['center_lng'] as num?)?.toDouble(),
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
  final hours = _text(row['opening_hours']);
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
    hours: row['is_open_24_hours'] == true
        ? const LocalText(ar: '24 ساعة', en: 'Open 24 hours')
        : hours == null
        ? null
        : LocalText(ar: hours, en: hours),
    phones: [
      for (final column in ['phone_number', 'secondary_phone'])
        if (_text(row[column]) case final phone?) _localPhone(phone),
    ],
    lat: (row['latitude'] as num?)?.toDouble() ?? governorate.lat,
    lng: (row['longitude'] as num?)?.toDouble() ?? governorate.lng,
    // The coordinates were not surveyed. Some are more than a kilometre off.
    approximate: true,
  );
}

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
