import 'package:geolocator/geolocator.dart';

/// Handles all Geolocator-related logic:
/// permission checks and fetching the current position.
class LocationHelper {
  static Future<bool> handleLocationPermission() async {
    bool isLocationServiceEnabled =
    await Geolocator.isLocationServiceEnabled();
    if (!isLocationServiceEnabled) {
      Geolocator.openLocationSettings();
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Geolocator.openAppSettings();
      return false;
    }

    return true;
  }

  static Future<Position> getCurrentPosition() async {
    return await Geolocator.getCurrentPosition();
  }
}