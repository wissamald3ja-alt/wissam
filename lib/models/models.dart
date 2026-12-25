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
  culture(Icons.palette_rounded);

  const PlaceCategory(this.icon);

  final IconData icon;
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
    required this.kmFromAmman,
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

  /// Road distance from Amman to the main town.
  final int kmFromAmman;

  final List<Place> places;

  String get photo => 'assets/photos/$id.jpg';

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
    required this.season,
    required this.minHours,
    required this.maxHours,
    required this.lat,
    required this.lng,
    this.approximate = false,
    this.hasPhoto = false,
  });

  final String id;
  final PlaceCategory category;
  final LocalText name;
  final LocalText summary;
  final LocalText about;
  final LocalText? tip;

  /// Best months or time of day.
  final LocalText season;

  final double minHours;
  final double maxHours;

  final double lat;
  final double lng;

  /// The coordinates are for the area, not the exact spot.
  final bool approximate;

  final bool hasPhoto;

  String? get photo => hasPhoto ? 'assets/photos/places/$id.jpg' : null;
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
    final path = license.toLowerCase().replaceFirst('cc ', '').replaceAll(' ', '/');
    return 'https://creativecommons.org/licenses/$path/';
  }
}
