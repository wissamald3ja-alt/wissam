import 'package:material_ui/material_ui.dart';

import '../data/catalog_controller.dart';
import '../l10n/formats.dart';
import '../links.dart';
import '../models/models.dart';
import '../settings/settings_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/layout.dart';
import '../widgets/place_row.dart';

class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key, required this.governorate, required this.initialCategory});

  final Governorate governorate;
  final PlaceCategory initialCategory;

  @override
  Widget build(BuildContext context) => TonedTheme(tone: governorate.tone, builder: _build);

  Widget _build(BuildContext context) {
    // Services may load while the screen is open.
    final governorate = Catalog.of(context).governorate(this.governorate.id);
    return DefaultTabController(
      length: PlaceCategory.values.length,
      initialIndex: initialCategory.index,
      animationDuration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : kTabScrollDuration,
      child: Scaffold(
        appBar: AppBar(
          title: Text(governorate.name.of(context)),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            labelPadding: const EdgeInsets.symmetric(horizontal: 12),
            tabs: [
              for (final category in PlaceCategory.values)
                Tab(
                  height: 48,
                  child: Row(
                    spacing: 8,
                    children: [Icon(category.icon, size: 20), Text(category.title(context.l10n))],
                  ),
                ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            for (final category in PlaceCategory.values)
              ListView(
                key: PageStorageKey(category),
                padding: EdgeInsets.fromLTRB(10, 12, 10, 24 + MediaQuery.paddingOf(context).bottom),
                children: [
                  for (final place in governorate.placesIn(category))
                    PageWidth(
                      child: PlaceRow(place: place, governorate: governorate),
                    ),
                  if (category.isService)
                    PageWidth(
                      child: _MapSearch(category: category, governorate: governorate),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Services open, close and move, so the maps app may know of more.
class _MapSearch extends StatelessWidget {
  const _MapSearch({required this.category, required this.governorate});

  final PlaceCategory category;
  final Governorate governorate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = governorate.name.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          if (governorate.placesIn(category).isEmpty)
            Text(l10n.noServices(name), style: Theme.of(context).textTheme.bodyLarge),
          OutlinedButton.icon(
            onPressed: () async {
              final query = l10n.serviceSearch(category.title(l10n), name);
              final opened = await openLink(mapSearchLink(Settings.read(context).mapApp, query));
              if (!opened && context.mounted) showMessage(context, l10n.couldNotOpenMaps);
            },
            icon: const Icon(Icons.search_rounded),
            label: Text(l10n.searchInMaps),
          ),
        ],
      ),
    );
  }
}
