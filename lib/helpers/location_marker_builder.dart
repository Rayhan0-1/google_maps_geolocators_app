import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Builds the marker widget shown for the user's current location.
class LocationMarkerBuilder {
  static Marker buildCurrentLocationMarker(LatLng position) {
    return Marker(
      markerId: MarkerId('current-location'),
      position: position,
      infoWindow: InfoWindow(
        title: 'My Current Location',
        snippet: '${position.latitude}, ${position.longitude}',
      ),
    );
  }
}