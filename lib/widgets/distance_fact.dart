import 'dart:math';

import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/formats.dart';
import '../location/location_controller.dart';
import '../settings/settings_controller.dart';
import 'layout.dart';

/// How far the user is from a point, or a button to find out.
class DistanceFact extends StatefulWidget {
  const DistanceFact({super.key, required this.lat, required this.lng});

  final double lat;
  final double lng;

  @override
  State<DistanceFact> createState() => _DistanceFactState();
}

class _DistanceFactState extends State<DistanceFact> {
  @override
  void initState() {
    super.initState();
    // The controller notifies at once, which is not allowed during a build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) UserLocation.read(context).refresh();
    });
  }

  Future<void> _find() async {
    final location = UserLocation.read(context);
    await location.find();
    if (!mounted) return;
    final l10n = context.l10n;
    final problem = switch (location.status) {
      LocationStatus.denied => l10n.locationDenied,
      LocationStatus.blocked => l10n.locationBlocked,
      LocationStatus.turnedOff => l10n.locationOff,
      LocationStatus.failed => l10n.locationFailed,
      LocationStatus.unknown || LocationStatus.searching || LocationStatus.found => null,
    };
    if (problem != null) showMessage(context, problem);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final location = UserLocation.of(context);
    if (location.position case final position?) {
      final metres = Geolocator.distanceBetween(position.lat, position.lng, widget.lat, widget.lng);
      final kilometres = max(1, (metres / 1000).round());
      return Fact(
        label: l10n.fromYou,
        value: formatDistance(l10n, kilometres, Settings.of(context).distanceUnit),
      );
    }
    if (location.status == LocationStatus.unknown || location.status == LocationStatus.searching) {
      return Fact(label: l10n.fromYou, value: l10n.locating);
    }
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.fromYou, style: text.bodySmall),
        TextButton.icon(
          onPressed: _find,
          style: TextButton.styleFrom(padding: EdgeInsets.zero, textStyle: text.titleMedium),
          icon: const Icon(Icons.my_location_rounded),
          label: Text(l10n.showDistance),
        ),
      ],
    );
  }
}
