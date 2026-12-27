import 'package:material_ui/material_ui.dart';

import '../data/photo_credits.dart';
import '../data/stored_photos.dart';
import '../l10n/formats.dart';
import '../links.dart';
import '../models/models.dart';
import 'layout.dart';

/// Some photos are both bundled and stored, or stand for two places.
final _credits = {
  for (final credit in [...photoCredits, ...storedPhotoCredits]) credit.source: credit,
}.values.toList();

class CreditsSheet extends StatelessWidget {
  const CreditsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (context, controller) => ListView.builder(
        controller: controller,
        padding: EdgeInsets.only(bottom: 24 + MediaQuery.viewPaddingOf(context).bottom),
        itemCount: _credits.length + 3,
        itemBuilder: (context, index) => switch (index) {
          0 => Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Heading(l10n.photoCredits),
                const SizedBox(height: 6),
                Text(l10n.photoCreditsNote, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          1 => _CreditTile(
            PhotoCredit(
              asset: '',
              title: l10n.mapCredit,
              author: 'Golbez, geoBoundaries',
              license: 'CC BY 2.5',
              source: 'https://www.geoboundaries.org/',
            ),
          ),
          2 => _CreditTile(
            PhotoCredit(
              asset: '',
              title: l10n.servicesCredit,
              author: 'OpenStreetMap contributors',
              license: 'ODbL 1.0',
              source: 'https://www.openstreetmap.org/copyright',
            ),
          ),
          _ => _CreditTile(_credits[index - 3]),
        },
      ),
    );
  }
}

class _CreditTile extends StatelessWidget {
  const _CreditTile(this.credit);

  final PhotoCredit credit;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      // The isolates keep Latin text in order in the Arabic layout.
      title: Text('\u2068${credit.title}\u2069', style: text.titleSmall),
      subtitle: Text(
        '${credit.author}\n${credit.license}\n\u2066${credit.licenseUrl}\u2069',
        style: text.bodySmall,
      ),
      trailing: const Icon(Icons.open_in_new_rounded, size: 20),
      onTap: () => _open(context),
    );
  }

  Future<void> _open(BuildContext context) async {
    final opened = await openLink(Uri.parse(credit.source));
    if (opened || !context.mounted) return;
    // The sheet would cover the snack bar.
    if (ModalRoute.of(context)!.isCurrent) Navigator.of(context).pop();
    showMessage(context, context.l10n.couldNotOpenLink);
  }
}
