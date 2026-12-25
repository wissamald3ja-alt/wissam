import 'package:material_ui/material_ui.dart';

import '../l10n/formats.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/layout.dart';
import '../widgets/place_row.dart';

class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key, required this.governorate, required this.initialCategory});

  final Governorate governorate;
  final PlaceCategory initialCategory;

  @override
  Widget build(BuildContext context) => TonedTheme(tone: governorate.tone, builder: _build);

  Widget _build(BuildContext context) => DefaultTabController(
    length: PlaceCategory.values.length,
    initialIndex: initialCategory.index,
    animationDuration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : kTabScrollDuration,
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
              ],
            ),
        ],
      ),
    ),
  );
}
