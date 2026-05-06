# Map Application

A Flutter application demonstrating Google Maps integration with location services, markers, and navigation features.

## Features

- 🗺️ **Interactive Maps** - Full Google Maps integration
- 📍 **Location Markers** - Add and manage custom markers
- 🧭 **Geocoding** - Address to coordinates conversion
- 📌 **Route Planning** - Calculate and display routes
- 🎨 **Map Customization** - Custom map styles and overlays
- 📱 **GPS Integration** - Real-time location tracking
- 🔍 **Search** - Search places and addresses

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
   cd map_application
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Google Maps API:**
   - Create a project in [Google Cloud Console](https://console.cloud.google.com)
   - Enable Maps SDK for Android and iOS
   - Get API key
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
├── models/                   # Location and marker models
├── services/                 # Google Maps services
├── widgets/                  # Map widgets
└── utils/                    # Utility functions
```

## Key Dependencies

- **google_maps_flutter** - Google Maps integration
- **geocoding** - Geocoding services
- **location** - Device location services

## Map Features

### Markers
- Add custom markers to map
- Custom marker icons
- Info windows with details
- Marker clustering

### Navigation
- Display routes between locations
- Calculate travel distance
- Show turn-by-turn directions

### Search
- Search places by name
- Search by coordinates
- Autocomplete suggestions

## Usage Example

```dart
// Get current location
Location location = Location();
LocationData currentLocation = await location.getLocation();

// Add marker
markersSet.add(
  Marker(
    markerId: MarkerId('marker_1'),
    position: LatLng(currentLocation.latitude!, currentLocation.longitude!),
    infoWindow: InfoWindow(title: 'Current Location'),
  ),
);

// Update map
setState(() {
  markers = markersSet;
});
```

## Best Practices

1. **API Key Security** - Use environment variables for API keys
2. **Performance** - Limit markers to improve performance
3. **Battery Life** - Use appropriate location update intervals
4. **Error Handling** - Handle location permission errors
5. **Caching** - Cache map tiles for offline use

## Permissions

### Android (AndroidManifest.xml)
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### iOS (Info.plist)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs your location to show on map</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>This app needs your location for location tracking</string>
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
