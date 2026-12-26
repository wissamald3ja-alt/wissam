import 'package:material_ui/material_ui.dart';

import '../data/catalog_controller.dart';
import '../l10n/formats.dart';
import '../models/models.dart';
import '../screens/governorate_screen.dart';
import '../theme/app_theme.dart';
import 'jordan_map.dart';
import 'layout.dart';
import 'photo.dart';

class RegionSection extends StatelessWidget {
  const RegionSection({super.key, required this.region});

  final Region region;

  @override
  Widget build(BuildContext context) {
    final members = Catalog.of(context).governoratesIn(region);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Heading(
                  region.title(context.l10n),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              JordanMap(highlighted: {for (final member in members) member.id}, width: 52),
            ],
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 640 ? 4 : 2;
              // A GridView would swallow the scroll keys while a tile has focus.
              return Column(
                spacing: 12,
                children: [
                  for (var first = 0; first < members.length; first += columns)
                    Row(
                      spacing: 12,
                      children: [
                        for (final member in members.skip(first).take(columns))
                          Expanded(child: SizedBox(height: 190, child: GovernorateTile(member))),
                      ],
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class GovernorateTile extends StatelessWidget {
  const GovernorateTile(this.governorate, {super.key});

  final Governorate governorate;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            PhotoHero(
              tag: 'governorate-${governorate.id}',
              child: Photo(governorate.photo, tone: governorate.tone, decodeWidth: 900),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xC7000000)],
                  stops: [0.4, 1],
                ),
              ),
            ),
            PositionedDirectional(
              start: 14,
              end: 14,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(governorate.name.of(context), style: text.titleLarge?.onPhoto),
                  ),
                  Text(
                    context.l10n.placeCount(governorate.places.length),
                    style: text.labelMedium?.onPhoto,
                  ),
                ],
              ),
            ),
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                // The default focus tint barely shows on a photo.
                focusColor: Colors.white.withValues(alpha: 0.35),
                onTap: () => openScreen(context, GovernorateScreen(governorate: governorate)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
