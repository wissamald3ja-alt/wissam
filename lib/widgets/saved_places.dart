import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../data/catalog_controller.dart';
import '../l10n/formats.dart';
import '../models/models.dart';
import '../screens/place_screen.dart';
import '../settings/settings_controller.dart';
import 'layout.dart';
import 'photo.dart';

class SavedPlaces extends StatelessWidget {
  const SavedPlaces({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = Catalog.of(context);
    final saved = [for (final id in Settings.of(context).savedPlaces) ?catalog.findPlace(id)];
    if (saved.isEmpty) return const SizedBox.shrink();
    return PageWidth(
      child: Padding(
        padding: const EdgeInsets.only(top: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Heading(context.l10n.savedPlaces),
            ),
            const SizedBox(height: 14),
            // Lets a mouse drag the row on the web.
            ScrollConfiguration(
              behavior: ScrollConfiguration.of(context)
                  .copyWith(dragDevices: PointerDeviceKind.values.toSet()),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    for (final (place, governorate) in saved)
                      _SavedPlace(place: place, governorate: governorate),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedPlace extends StatelessWidget {
  const _SavedPlace({required this.place, required this.governorate});

  final Place place;
  final Governorate governorate;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => openPlace(context, place, governorate),
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 156,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 156,
                height: 104,
                child: PlaceThumbnail(place: place, governorate: governorate),
              ),
              const SizedBox(height: 8),
              Text(
                place.name.of(context),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.titleSmall,
              ),
              Text(governorate.name.of(context), style: text.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
