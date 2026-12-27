import 'package:material_ui/material_ui.dart';

import '../data/photo_credits.dart';
import '../data/stored_photos.dart';
import '../l10n/formats.dart';
import '../links.dart';
import '../models/models.dart';
import '../settings/settings_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/jordan_map.dart';
import '../widgets/layout.dart';
import '../widgets/photo.dart';
import '../widgets/photo_app_bar.dart';

void openPlace(BuildContext context, Place place, Governorate governorate) =>
    openScreen(context, PlaceScreen(place: place, governorate: governorate));

class PlaceScreen extends StatelessWidget {
  const PlaceScreen({super.key, required this.place, required this.governorate});

  final Place place;
  final Governorate governorate;

  @override
  Widget build(BuildContext context) => TonedTheme(tone: governorate.tone, builder: _build);

  Widget _build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final settings = Settings.of(context);
    final saved = settings.isSaved(place.id);
    final saveIcon = saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded;
    final saveTooltip = saved ? l10n.unsavePlace : l10n.savePlace;
    void toggleSaved() => settings.toggleSaved(place.id);
    final name = place.name.of(context);
    final governorateName = governorate.name.of(context);
    final credit = place.photoUrl == null
        ? photoCreditFor(place.photo)
        : storedPhotoCreditFor(place.photoUrl);
    final about = place.about.of(context);
    final address = place.address;
    final hours = place.hours;
    final tip = place.tip;
    return Scaffold(
      body: CustomScrollView(
        primary: true,
        slivers: [
          if (place.showsPhoto)
            PhotoAppBar(
              color: governorate.tone,
              height: 330,
              title: name,
              photo: PhotoHero(
                tag: 'place-${place.id}',
                child: PlacePhoto(place, tone: governorate.tone),
              ),
              headline: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    namesRoute: true,
                    child: Text(
                      name,
                      // Clear of the buttons on a split screen.
                      maxLines: MediaQuery.sizeOf(context).height < 500 ? 2 : 4,
                      overflow: TextOverflow.ellipsis,
                      style: text.headlineLarge?.onPhoto,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.placeSubtitle(governorateName, place.category.title(l10n)),
                    style: text.bodyLarge?.onPhoto,
                  ),
                ],
              ),
              actions: [
                OverPhotoButton(icon: saveIcon, tooltip: saveTooltip, onPressed: toggleSaved),
              ],
            )
          else
            SliverAppBar(
              pinned: true,
              // The place names the screen, not the governorate.
              excludeHeaderSemantics: true,
              title: Text(governorateName),
              actions: [
                IconButton(icon: Icon(saveIcon), tooltip: saveTooltip, onPressed: toggleSaved),
                const SizedBox(width: 8),
              ],
            ),
          SliverToBoxAdapter(
            child: PageWidth(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, place.showsPhoto ? 24 : 12, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!place.showsPhoto) ...[
                      Semantics(
                        container: true,
                        header: true,
                        namesRoute: true,
                        child: Text(name, style: text.headlineLarge),
                      ),
                      const SizedBox(height: 4),
                      Text(place.category.title(l10n), style: text.bodySmall),
                      const SizedBox(height: 20),
                    ],
                    if (about.isNotEmpty) Text(about, style: text.bodyLarge),
                    if ((place.visit(context), place.season) case (
                      final visit?,
                      final season?,
                    )) ...[
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 36,
                        runSpacing: 16,
                        children: [
                          Fact(label: l10n.visitLength, value: visit),
                          Fact(label: l10n.bestTime, value: season.of(context)),
                        ],
                      ),
                    ],
                    if (address != null || hours != null) ...[
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 36,
                        runSpacing: 16,
                        children: [
                          if (address != null) Fact(label: l10n.address, value: address),
                          if (hours != null)
                            Fact(label: l10n.openingHours, value: hours.of(context)),
                        ],
                      ),
                    ],
                    for (final number in [
                      ...place.phones,
                      if (place.category == PlaceCategory.medical) emergencyNumber,
                    ])
                      Padding(padding: const EdgeInsets.only(top: 16), child: _CallButton(number)),
                    if (tip != null) ...[
                      const SizedBox(height: 32),
                      Heading(l10n.tip),
                      const SizedBox(height: 8),
                      Text(tip.of(context), style: text.bodyLarge),
                    ],
                    const SizedBox(height: 32),
                    Heading(l10n.whereItIs),
                    const SizedBox(height: 14),
                    GovernorateMap(
                      id: governorate.id,
                      label: l10n.mapLabel(name),
                      dots: [MapPaths.project(place.lat, place.lng)],
                      dotRadius: 7,
                    ),
                    if (place.approximate) ...[
                      const SizedBox(height: 10),
                      Text(l10n.approximateLocation, style: text.bodySmall),
                    ],
                    if (!context.isArabic) ...[
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: () => openSheet(
                          context,
                          _ArabicNameSheet(place: place, governorate: governorate),
                        ),
                        icon: const Icon(Icons.record_voice_over_rounded),
                        label: Text(l10n.showArabicName),
                      ),
                    ],
                    if (credit != null) ...[
                      const SizedBox(height: 24),
                      Text(l10n.photoBy(credit.author, credit.license), style: text.bodySmall),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _MapButton(place: place, governorate: governorate),
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton(this.number);

  final String number;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = formatPhone(number);
    return OutlinedButton.icon(
      onPressed: () async {
        final opened = await openLink(callLink(number));
        if (!opened && context.mounted) showMessage(context, l10n.couldNotOpenDialler(text));
      },
      icon: const Icon(Icons.call_rounded),
      label: Text(number == emergencyNumber ? l10n.emergency(number) : l10n.callNumber(text)),
    );
  }
}

class _MapButton extends StatelessWidget {
  const _MapButton({required this.place, required this.governorate});

  final Place place;
  final Governorate governorate;

  Uri _link(MapApp app) => place.findByName
      ? mapSearchLink(app, '${place.name.ar}، ${governorate.name.ar}، الأردن')
      : mapLink(app, place.lat, place.lng);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: PageWidth(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: FilledButton.icon(
              onPressed: () async {
                final opened = await openLink(_link(Settings.read(context).mapApp));
                if (!opened && context.mounted) {
                  showMessage(context, context.l10n.couldNotOpenMaps);
                }
              },
              icon: const Icon(Icons.directions_rounded),
              label: Text(context.l10n.openInMaps),
            ),
          ),
        ),
      ),
    );
  }
}

/// Large Arabic name to show to a driver.
class _ArabicNameSheet extends StatelessWidget {
  const _ArabicNameSheet({required this.place, required this.governorate});

  final Place place;
  final Governorate governorate;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            ForeignText(
              languageCode: 'ar',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('من فضلك، أريد الذهاب إلى', style: text.titleMedium),
                  const SizedBox(height: 12),
                  Text(
                    place.name.ar,
                    // Already large. Scaling it further would split long words.
                    textScaler: TextScaler.noScaling,
                    style: text.displayMedium?.copyWith(height: 1.35),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'محافظة ${governorate.name.ar}',
                    style: text.headlineSmall?.copyWith(height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(context.l10n.showArabicNameHint, style: text.bodySmall),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.close),
            ),
          ],
        ),
      ),
    );
  }
}
