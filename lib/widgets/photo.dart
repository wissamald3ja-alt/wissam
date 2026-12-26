import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

class Photo extends StatelessWidget {
  const Photo(this.asset, {super.key, required this.tone, this.decodeWidth});

  final String asset;

  /// Shown until the photo has loaded.
  final Color tone;

  /// Saves memory on thumbnails.
  final int? decodeWidth;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: tone,
    child: Image.asset(
      asset,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      cacheWidth: decodeWidth,
      excludeFromSemantics: true,
    ),
  );
}

/// The photo of a place from the database, or else the bundled one, or else the icon of its category.
class PlacePhoto extends StatelessWidget {
  const PlacePhoto(this.place, {super.key, required this.tone, this.decodeWidth});

  final Place place;
  final Color tone;
  final int? decodeWidth;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: tone,
    child: switch (place.photoUrl) {
      null => _bundled(),
      final url => Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        cacheWidth: decodeWidth,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) => _bundled(),
      ),
    },
  );

  Widget _bundled() => switch (place.photo) {
    null => Center(child: Icon(place.category.icon, size: 32, color: Colors.white)),
    final asset => Photo(asset, tone: tone, decodeWidth: decodeWidth),
  };
}

class PhotoHero extends StatelessWidget {
  const PhotoHero({super.key, required this.tag, required this.child});

  final String tag;
  final Widget child;

  @override
  Widget build(BuildContext context) => HeroMode(
    enabled: !MediaQuery.disableAnimationsOf(context),
    child: Hero(
      tag: tag,
      // The photo on the new screen may still be decoding.
      flightShuttleBuilder: (_, _, _, from, _) => (from.widget as Hero).child,
      child: child,
    ),
  );
}

class PlaceThumbnail extends StatelessWidget {
  const PlaceThumbnail({super.key, required this.place, required this.governorate});

  final Place place;
  final Governorate governorate;

  @override
  Widget build(BuildContext context) {
    final thumbnail = ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: PlacePhoto(place, tone: governorate.tone, decodeWidth: 540),
    );
    return place.showsPhoto ? PhotoHero(tag: 'place-${place.id}', child: thumbnail) : thumbnail;
  }
}
