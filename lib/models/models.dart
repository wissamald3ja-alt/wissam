import 'package:material_ui/material_ui.dart';

class LocalText {
  const LocalText({required this.ar, required this.en});

  final String ar;
  final String en;

  String of(BuildContext context) => forLanguage(Localizations.localeOf(context).languageCode);

  String forLanguage(String languageCode) => languageCode == 'ar' ? ar : en;
}

enum Region { north, central, south }

enum PlaceCategory {
  tourist(Icons.place_rounded),
  entertainment(Icons.attractions_rounded),
  nature(Icons.landscape_rounded),
  antiquities(Icons.account_balance_rounded),
  dams(Icons.water_rounded),
  culture(Icons.palette_rounded),
  medical(Icons.local_hospital_rounded),
  carRental(Icons.car_rental_rounded);

  const PlaceCategory(this.icon);

  final IconData icon;

  /// Somewhere to get help or a car, not a sight to visit.
  bool get isService => this == medical || this == carRental;
}

class Governorate {
  const Governorate({
    required this.id,
    required this.region,
    required this.tone,
    required this.name,
    required this.tagline,
    required this.about,
    required this.bestSeason,
    required this.lat,
    required this.lng,
    required this.places,
  });

  final String id;
  final Region region;

  /// Accent colour of its screens.
  final Color tone;

  final LocalText name;
  final LocalText tagline;
  final LocalText about;
  final LocalText bestSeason;

  /// The main town. Distances from the user are measured to it.
  final double lat;
  final double lng;

  final List<Place> places;

  String get photo => 'assets/photos/$id.jpg';

  Governorate copyWith({LocalText? name, double? lat, double? lng, List<Place>? places}) =>
      Governorate(
        id: id,
        region: region,
        tone: tone,
        name: name ?? this.name,
        tagline: tagline,
        about: about,
        bestSeason: bestSeason,
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
        places: places ?? this.places,
      );

  List<Place> placesIn(PlaceCategory category) => [
    for (final place in places)
      if (place.category == category) place,
  ];
}

class Place {
  const Place({
    required this.id,
    required this.category,
    required this.name,
    required this.summary,
    required this.about,
    this.tip,
    required LocalText this.season,
    required double this.minHours,
    required double this.maxHours,
    required this.lat,
    required this.lng,
    this.approximate = false,
    this.hasPhoto = false,
  }) : photoUrl = null,
       address = null,
       hours = null,
       phones = const [],
       findByName = false;

  /// A hospital or a car rental office. These have no season or visit length.
  const Place.service({
    required this.id,
    required this.category,
    required this.name,
    required this.summary,
    required this.about,
    this.tip,
    this.address,
    this.hours,
    this.phones = const [],
    required this.lat,
    required this.lng,
    this.approximate = false,
  }) : season = null,
       minHours = null,
       maxHours = null,
       findByName = approximate,
       hasPhoto = false,
       photoUrl = null;

  /// A sight from the database. It has a season and visit length only if it is bundled too.
  const Place.loaded({
    required this.id,
    required this.category,
    required this.name,
    required this.summary,
    required this.about,
    this.tip,
    this.season,
    this.minHours,
    this.maxHours,
    this.address,
    this.hours,
    this.phones = const [],
    required this.lat,
    required this.lng,
    required this.approximate,
    required this.findByName,
    required this.hasPhoto,
    this.photoUrl,
  });

  Place withPhotoUrl(String url) => Place.loaded(
    id: id,
    category: category,
    name: name,
    summary: summary,
    about: about,
    tip: tip,
    season: season,
    minHours: minHours,
    maxHours: maxHours,
    address: address,
    hours: hours,
    phones: phones,
    lat: lat,
    lng: lng,
    approximate: approximate,
    findByName: findByName,
    hasPhoto: hasPhoto,
    photoUrl: url,
  );

  final String id;
  final PlaceCategory category;
  final LocalText name;
  final LocalText summary;

  /// Empty if the database has no description in the language.
  final LocalText about;
  final LocalText? tip;

  /// Best months or time of day. Null if not known.
  final LocalText? season;

  /// Null if not known.
  final double? minHours;
  final double? maxHours;

  /// In Arabic. Only for services and places from the database, like [hours] and [phones].
  final String? address;

  final LocalText? hours;

  /// As dialled inside Jordan, with spaces: '05 324 4100'.
  final List<String> phones;

  final double lat;
  final double lng;

  /// The coordinates are for the area, not the exact spot.
  final bool approximate;

  /// The coordinates may be far off, so the maps button searches for the name.
  final bool findByName;

  /// Whether a photo is bundled.
  final bool hasPhoto;

  /// In Supabase Storage. The bundled [photo] stands in for it when it does not load.
  final String? photoUrl;

  String? get photo => hasPhoto ? 'assets/photos/places/$id.jpg' : null;

  bool get showsPhoto => hasPhoto || photoUrl != null;
}

class PhotoCredit {
  const PhotoCredit({
    required this.asset,
    required this.title,
    required this.author,
    required this.license,
    required this.source,
  });

  final String asset;
  final String title;
  final String author;
  final String license;
  final String source;

  /// 'CC BY-SA 3.0 de' is at /licenses/by-sa/3.0/de/.
  String get licenseUrl {
    if (license.startsWith('ODbL')) return 'https://opendatacommons.org/licenses/odbl/1-0/';
    if (license == 'CC0') return 'https://creativecommons.org/publicdomain/zero/1.0/';
    if (license == 'Public domain') return 'https://creativecommons.org/publicdomain/mark/1.0/';
    final path = license.toLowerCase().replaceFirst('cc ', '').replaceAll(' ', '/');
    return 'https://creativecommons.org/licenses/$path/';
  }
}
