# Folks Management

A comprehensive Flutter management application designed for handling teams, schedules, media content, and location-based services with real-time synchronization.

## Features

- 👥 **User Management** - Firebase authentication and user profiles
- 📹 **Video Management** - Video player integration with Flick video player
- 📄 **PDF Viewer** - Built-in PDF viewing capabilities
- 🗺️ **Location Services** - Google Maps and geocoding integration
- 📁 **File Management** - File picker for document handling
- 📊 **Data Tables** - Slidable tables for data management
- 🔄 **Real-time Sync** - Cloud Firestore for instant updates
- 🎬 **Media Support** - Image picking and storage management
- 📅 **Calendar Integration** - Schedule management
- 🎨 **Material Design** - Modern UI with Google Fonts

## Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / Xcode
- Firebase Project
- Google Cloud Console (for Google Maps API key)
- Git

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd folks_management
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase:**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories:
     - Android: `android/app/`
     - iOS: `ios/Runner/`

4. **Configure Google Maps:**
   - Get API key from [Google Cloud Console](https://console.cloud.google.com)
   - Add to Android `AndroidManifest.xml`
   - Add to iOS `Info.plist`

5. **Firebase Setup:**
   - Enable Firestore Database
   - Enable Firebase Authentication
   - Enable Firebase Storage
   - Configure security rules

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
├── screens/                  # UI screens
├── models/                   # Data models
├── services/                 # Firebase and API services
├── widgets/                  # Reusable widgets
├── providers/                # State management
└── utils/                    # Utility functions
```

## Key Dependencies

- **firebase_core** (^3.15.1) - Firebase initialization
- **firebase_auth** (^5.6.2) - Authentication
- **cloud_firestore** (^5.6.11) - Cloud database
- **firebase_storage** (^12.4.9) - Cloud storage
- **google_maps_flutter** (^2.10.1) - Maps integration
- **video_player** (^2.9.5) - Video playback
- **flick_video_player** (^0.9.0) - Enhanced video player
- **file_picker** (^10.2.0) - File selection
- **flutter_cached_pdfview** (^0.4.3) - PDF viewing

## Firebase Configuration

### Storage Rules
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### Firestore Rules
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Storage Management

This app handles multiple types of media:

1. **Videos** - Stored in Firebase Storage with metadata in Firestore
2. **PDFs** - Cached locally with cloud backup
3. **Images** - Optimized storage with compression
4. **Documents** - File-based storage with indexing

### Best Practices

- Implement file size limits
- Compress media before upload
- Use caching for frequently accessed files
- Monitor storage quotas
- Implement cleanup for unused files

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
