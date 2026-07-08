# Real-Time Location Tracker (Google Maps + Geolocator)

A Flutter app that tracks the user's real-time location on Google Maps, draws a moving polyline, and shows location details in a marker info window.

## Features

1. **Automatic Map Animation**
   Google Map view smoothly animates the camera to the user's current location.

2. **Real-Time Location Updates**
   Fetches the user's current location every 10 seconds and updates the marker position accordingly.

3. **Polyline Tracking**
   Draws and continuously updates a polyline connecting the previous and current locations as the user moves.

4. **Marker Information Window**
   Tapping the marker opens an info window showing "My Current Location" along with the current latitude and longitude.

## Tech Stack

- Flutter
- [google_maps_flutter](https://pub.dev/packages/google_maps_flutter) `^2.17.1`
- [geolocator](https://pub.dev/packages/geolocator) `^14.0.3`

## Project Structure

```
lib/
├── main.dart
├── real_time_location_screen.dart
├── helpers/
│   ├── location_helper.dart          # Handles location permissions & fetching position
│   └── location_marker_builder.dart  # Builds the current-location marker
└── widgets/
    └── location_tracker_app_bar.dart # Custom app bar
```

## Setup & Run

1. Clone the repository and get dependencies:
   ```
   flutter pub get
   ```

2. Add your Google Maps API key in `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_API_KEY_HERE"/>
   ```

3. Make sure the following permissions are present in `AndroidManifest.xml`:
   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
   <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
   ```

4. Run the app on a physical device (recommended, for accurate location updates):
   ```
   flutter run
   ```

## Notes

- Location permission must be granted at runtime for the app to function.
- Best tested on a physical device since location changes are more realistic than emulators.