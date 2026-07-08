import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'widgets/location_tracker_app_bar.dart';
import 'helpers/location_helper.dart';
import 'helpers/location_marker_builder.dart';

class RealTimeLocationScreen extends StatefulWidget {
  const RealTimeLocationScreen({super.key});

  @override
  State<RealTimeLocationScreen> createState() =>
      _RealTimeLocationScreenState();
}

class _RealTimeLocationScreenState extends State<RealTimeLocationScreen> {
  GoogleMapController? _mapController;
  Timer? _locationTimer;

  LatLng? _currentLatLng;

  final Set<Marker> _markers = {};
  final List<LatLng> _polylinePoints = [];

  @override
  void initState() {
    super.initState();
    _startLocationUpdates();
  }

  /// Starts fetching location immediately, then every 10 seconds
  void _startLocationUpdates() async {
    bool isPermissionEnabled =
    await LocationHelper.handleLocationPermission();
    if (!isPermissionEnabled) return;

    /// Get location once immediately
    await _fetchAndUpdateLocation(animateCamera: true);

    /// Then repeat every 10 seconds
    _locationTimer = Timer.periodic(const Duration(seconds: 10), (
        timer,
        ) async {
      await _fetchAndUpdateLocation(animateCamera: true);
    });
  }

  Future<void> _fetchAndUpdateLocation({bool animateCamera = false}) async {
    try {
      final position = await LocationHelper.getCurrentPosition();
      LatLng newLatLng = LatLng(position.latitude, position.longitude);

      setState(() {
        _currentLatLng = newLatLng;
        _polylinePoints.add(newLatLng);

        _markers.clear();
        _markers.add(
          LocationMarkerBuilder.buildCurrentLocationMarker(newLatLng),
        );
      });

      if (animateCamera && _mapController != null) {
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: newLatLng, zoom: 16),
          ),
        );
      }
    } catch (e) {
      print('Error fetching location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const LocationTrackerAppBar(),
      body: _currentLatLng == null
          ? Center(child: CircularProgressIndicator())
          : GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _currentLatLng!,
          zoom: 16,
        ),
        markers: _markers,
        polylines: <Polyline>{
          Polyline(
            polylineId: PolylineId('location-track'),
            points: _polylinePoints,
            color: Colors.blue,
            width: 5,
          ),
        },
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        zoomControlsEnabled: true,
        onMapCreated: (GoogleMapController controller) {
          _mapController = controller;
        },
      ),
    );
  }

  @override
  void dispose() {
    _locationTimer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }
}