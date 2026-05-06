# Sample Google Map

A Flutter sample application demonstrating basic Google Maps implementation and features.

## Features

- 🗺️ **Google Maps Display** - Embed and display Google Maps
- 📍 **Location Markers** - Add markers to map
- 🎨 **Map Customization** - Style and customize map appearance
- 🧭 **Camera Controls** - Pan, zoom, and rotate map
- 📌 **Info Windows** - Display information for locations
- ✏️ **Map Drawing** - Draw polylines and polygons
- 🔍 **Map Search** - Search and navigate to locations

## Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / Xcode
- Google Cloud Console (for Maps API key)
- Git

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd sample_google_map
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Google Maps API:**
   - Create project in [Google Cloud Console](https://console.cloud.google.com)
   - Enable Maps SDK for Android and iOS
   - Create API key
   - Add to `android/app/src/main/AndroidManifest.xml`:
     ```xml
     <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_API_KEY_HERE"/>
     ```
   - Add to `ios/Runner/Info.plist`:
     ```xml
     <key>com.google.ios.maps.API_KEY</key>
     <string>YOUR_API_KEY_HERE</string>
     ```

## Running the App

### Development
```bash
flutter run
```

### Release Build
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/                  # Map screens
├── models/                   # Marker and location models
└── widgets/                  # Custom map widgets
```

## Key Dependencies

- **google_maps_flutter** - Google Maps integration
- **location** - Device location access

## Basic Usage

### Initialize Map Controller
```dart
late GoogleMapController mapController;

void _onMapCreated(GoogleMapController controller) {
  mapController = controller;
}
```

### Add Marker
```dart
markers.add(
  Marker(
    markerId: MarkerId('marker_1'),
    position: LatLng(37.7749, -122.4194),
    infoWindow: InfoWindow(title: 'San Francisco'),
  ),
);
```

### Draw Polyline
```dart
polylines.add(
  Polyline(
    polylineId: PolylineId('route_1'),
    points: [LatLng(37.7749, -122.4194), LatLng(34.0522, -118.2437)],
    color: Colors.blue,
  ),
);
```

## Map Styling

```dart
GoogleMap(
  initialCameraPosition: CameraPosition(
    target: LatLng(37.7749, -122.4194),
    zoom: 12,
  ),
  style: mapStyle, // Custom map style JSON
  markers: markers,
  polylines: polylines,
  myLocationEnabled: true,
  myLocationButtonEnabled: true,
  onMapCreated: _onMapCreated,
)
```

## Permissions

### Android (AndroidManifest.xml)
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### iOS (Info.plist)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs your location</string>
```

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
