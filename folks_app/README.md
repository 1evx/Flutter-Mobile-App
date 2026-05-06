# Folks App

A comprehensive Flutter application for connecting and managing people with real-time features, location services, and multimedia support.

## Features

- 🔐 **Firebase Authentication** - Google Sign-In and email/password authentication
- 🗺️ **Google Maps Integration** - Real-time location tracking and map features
- 📸 **Image Management** - Image picker and Firebase Storage integration
- 📅 **Calendar Support** - Table calendar with event management
- 🔄 **Real-time Database** - Cloud Firestore integration
- 🧭 **Geocoding** - Address and location conversion
- 📱 **Smooth Navigation** - Curved navigation bar with smooth page indicators
- 🎯 **Data Tables** - Slidable and interactive data presentation
- 🎨 **Material Design** - Beautiful UI with Google Fonts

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
   cd folks_app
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
└── utils/                    # Utility functions
```

## Key Dependencies

- **firebase_core** (^3.4.0) - Firebase initialization
- **cloud_firestore** (^5.6.9) - Cloud database
- **firebase_auth** (^5.6.0) - Authentication
- **firebase_storage** (^12.2.0) - Cloud storage
- **google_maps_flutter** (^2.6.1) - Maps integration
- **provider** (^6.1.2) - State management
- **google_sign_in** (^7.0.0) - Google authentication

## Storage Configuration

This app uses Firebase Storage for handling images and files. To properly manage storage:

1. **Enable Firebase Storage** in your Firebase project
2. **Set Security Rules** for public/private access as needed
3. **Configure Storage Limits** in Firebase console
4. **Handle Storage Errors** with proper error callbacks

## Firebase Security Rules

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

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
