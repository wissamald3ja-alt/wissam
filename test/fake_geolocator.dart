import 'package:geolocator/geolocator.dart';

/// A device in central Amman.
class FakeGeolocator extends GeolocatorPlatform {
  FakeGeolocator({
    this.permission = LocationPermission.whileInUse,
    this.answer = LocationPermission.whileInUse,
    this.enabled = true,
    this.finds = true,
  });

  LocationPermission permission;

  /// What the user picks when asked.
  LocationPermission answer;

  bool enabled;
  bool finds;

  /// How often the user was asked.
  int requests = 0;

  @override
  Future<bool> isLocationServiceEnabled() async => enabled;

  @override
  Future<LocationPermission> checkPermission() async => permission;

  @override
  Future<LocationPermission> requestPermission() async {
    requests++;
    return permission = answer;
  }

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) async {
    if (!finds) throw const PositionUpdateException('No position');
    return Position(
      latitude: 31.9552,
      longitude: 35.945,
      timestamp: DateTime(2026),
      accuracy: 100,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );
  }
}
