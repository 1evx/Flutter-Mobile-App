# Sample Firebase Backend

A Flutter sample application demonstrating Firebase backend integration for real-time data synchronization and server-side operations.

## Features

- ☁️ **Firebase Integration** - Cloud Firestore backend
- 🔐 **Authentication** - User authentication and management
- 📡 **Real-time Sync** - Real-time data synchronization
- 💾 **Data Persistence** - Offline data caching
- 🔔 **Push Notifications** - Firebase Cloud Messaging (FCM)
- 📊 **Analytics** - Firebase Analytics integration
- 🎯 **Remote Config** - Dynamic configuration management

## Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / Xcode
- Firebase Project
- Git

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd sample_firebase_backend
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

4. **Setup Firebase Services:**
   - Enable Cloud Firestore
   - Enable Firebase Authentication
   - Setup Firebase Cloud Messaging
   - Enable Firebase Analytics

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
├── services/                 # Firebase services
├── models/                   # Data models
├── providers/                # State management
└── utils/                    # Utility functions
```

## Firebase Services

### Authentication
```dart
FirebaseAuth auth = FirebaseAuth.instance;
await auth.signInWithEmailAndPassword(email: email, password: password);
```

### Firestore Database
```dart
FirebaseFirestore firestore = FirebaseFirestore.instance;
await firestore.collection('users').add(userData);
```

### Cloud Messaging
```dart
FirebaseMessaging messaging = FirebaseMessaging.instance;
await messaging.requestPermission();
```

### Analytics
```dart
FirebaseAnalytics analytics = FirebaseAnalytics.instance;
await analytics.logEvent(name: 'screen_view', parameters: {'screen_name': 'home'});
```

## Key Dependencies

- **firebase_core** - Firebase initialization
- **firebase_auth** - Authentication
- **cloud_firestore** - Database
- **firebase_messaging** - Push notifications
- **firebase_analytics** - Analytics

## Firestore Security Rules

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /public/{document=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

## Best Practices

1. **Data Validation** - Validate data before sending to backend
2. **Error Handling** - Implement comprehensive error handling
3. **Offline Support** - Enable offline persistence
4. **Security Rules** - Implement proper security rules
5. **Performance** - Use pagination and indexing
6. **Monitoring** - Monitor Firebase usage and quotas

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
