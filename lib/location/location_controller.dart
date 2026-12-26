import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

enum LocationStatus { unknown, searching, found, denied, blocked, turnedOff, failed }

typedef Coordinates = ({double lat, double lng});

/// Finds where the user is. The position stays on the device and is never stored.
class LocationController extends ChangeNotifier {
  static const _maxAge = Duration(minutes: 5);

  LocationStatus _status = LocationStatus.unknown;
  Coordinates? _position;
  DateTime? _foundAt;

  LocationStatus get status => _status;

  /// The last position found. Kept while a newer one is looked up.
  Coordinates? get position => _position;

  /// For screens that show a distance. After a refusal, only [find] asks again.
  void refresh() {
    final foundAt = _foundAt;
    final recent = foundAt != null && DateTime.now().difference(foundAt) < _maxAge;
    final refused = _status == LocationStatus.denied || _status == LocationStatus.blocked;
    if (!recent && !refused) unawaited(find());
  }

  Future<void> find() async {
    if (_status == LocationStatus.searching) return;
    _setStatus(LocationStatus.searching);
    _setStatus(await _find());
  }

  Future<LocationStatus> _find() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return LocationStatus.turnedOff;
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) return LocationStatus.denied;
      if (permission == LocationPermission.deniedForever) return LocationStatus.blocked;
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 20),
        ),
      );
      _position = (lat: position.latitude, lng: position.longitude);
      _foundAt = DateTime.now();
      return LocationStatus.found;
    } catch (_) {
      // Timeouts, and browsers without geolocation.
      return LocationStatus.failed;
    }
  }

  void _setStatus(LocationStatus status) {
    _status = status;
    notifyListeners();
  }
}

class UserLocation extends InheritedNotifier<LocationController> {
  const UserLocation({super.key, required LocationController controller, required super.child})
    : super(notifier: controller);

  static LocationController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<UserLocation>()!.notifier!;

  /// For callbacks. Does not listen.
  static LocationController read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<UserLocation>()!.notifier!;
}
