import 'package:material_ui/material_ui.dart';

import '../data/catalog_controller.dart';
import '../l10n/formats.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/distance_fact.dart';
import '../widgets/jordan_map.dart';
import '../widgets/layout.dart';
import '../widgets/photo.dart';
import '../widgets/photo_app_bar.dart';
import 'places_screen.dart';

class GovernorateScreen extends StatelessWidget {
  const GovernorateScreen({super.key, required this.governorate});

  final Governorate governorate;

  @override
  Widget build(BuildContext context) => TonedTheme(tone: governorate.tone, builder: _build);

  Widget _build(BuildContext context) {
    // Services may load while the screen is open.
    final governorate = Catalog.of(context).governorate(this.governorate.id);
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final name = governorate.name.of(context);
    return Scaffold(
      body: CustomScrollView(
        primary: true,
        slivers: [
          PhotoAppBar(
            color: governorate.tone,
            height: 330,
            title: name,
            photo: PhotoHero(
              tag: 'governorate-${governorate.id}',
              child: Photo(governorate.photo, tone: governorate.tone),
            ),
            headline: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  namesRoute: true,
                  child: Text(name, style: text.displayMedium?.onPhoto),
                ),
                const SizedBox(height: 4),
                Text(governorate.tagline.of(context), style: text.bodyLarge?.onPhoto),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: PageWidth(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(governorate.about.of(context), style: text.bodyLarge),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 36,
                      runSpacing: 16,
                      children: [
                        DistanceFact(lat: governorate.lat, lng: governorate.lng),
                        Fact(label: l10n.bestTime, value: governorate.bestSeason.of(context)),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Heading(l10n.exploreGovernorate(name)),
                    const SizedBox(height: 4),
                    for (final category in PlaceCategory.values)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(category.icon, color: theme.colorScheme.primary),
                        title: Text(category.title(l10n)),
                        subtitle: Text(switch (governorate.placesIn(category).length) {
                          0 => l10n.searchInMaps,
                          final count => l10n.placeCount(count),
                        }),
                        onTap: () => openScreen(
                          context,
                          PlacesScreen(governorate: governorate, initialCategory: category),
                        ),
                      ),
                    const SizedBox(height: 28),
                    Heading(l10n.whereItIs),
                    const SizedBox(height: 14),
                    GovernorateMap(
                      id: governorate.id,
                      label: l10n.mapLabel(name),
                      height: 230,
                      dots: [
                        for (final place in governorate.places)
                          MapPaths.project(place.lat, place.lng),
                      ],
                    ),
                    SizedBox(height: 32 + MediaQuery.paddingOf(context).bottom),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
