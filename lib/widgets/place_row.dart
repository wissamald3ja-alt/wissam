import 'package:material_ui/material_ui.dart';

import '../l10n/formats.dart';
import '../models/models.dart';
import '../screens/place_screen.dart';
import '../settings/settings_controller.dart';
import 'layout.dart';
import 'photo.dart';

class PlaceRow extends StatelessWidget {
  const PlaceRow({
    super.key,
    required this.place,
    required this.governorate,
    this.showGovernorate = false,
  });

  final Place place;
  final Governorate governorate;

  /// Replaces the visit length or phone number in search results.
  final bool showGovernorate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // With large text, long words don't fit next to the picture.
    final stacked = MediaQuery.sizeOf(context).width < 186 + 125 * (1 + extraTextScale(context));
    final picture = SizedBox.square(
      dimension: 104,
      child: PlaceThumbnail(place: place, governorate: governorate),
    );
    final phone = place.phones.firstOrNull;
    final note = showGovernorate
        ? governorate.name.of(context)
        : place.visit(context) ?? (phone == null ? null : formatPhone(phone));
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(place.name.of(context), style: theme.textTheme.titleMedium)),
            if (Settings.of(context).isSaved(place.id))
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 8, top: 2),
                child: Icon(
                  Icons.bookmark_rounded,
                  size: 20,
                  color: scheme.primary,
                  semanticLabel: context.l10n.saved,
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          place.summary.of(context),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        if (note != null) ...[
          const SizedBox(height: 6),
          Text(note, style: theme.textTheme.labelMedium?.copyWith(color: scheme.primary)),
        ],
      ],
    );
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => openPlace(context, place, governorate),
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [picture, details],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 14,
                  children: [
                    picture,
                    Expanded(child: details),
                  ],
                ),
        ),
      ),
    );
  }
}
