# Sample Firebase Auth

A Flutter sample application demonstrating Firebase authentication implementation with email/password and Google Sign-In.

## Features

- 🔐 **Email/Password Authentication** - Register and login with email
- 🔑 **Google Sign-In** - One-click Google authentication
- 👤 **User Profile Management** - View and update user information
- 🔄 **Session Management** - Persistent user sessions
- 🚪 **Logout Functionality** - Secure logout
- 📱 **Error Handling** - Comprehensive error messages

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
   cd sample_firebase_auth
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

4. **Enable Authentication Methods:**
   - Enable Email/Password authentication
   - Enable Google Sign-In
   - Configure OAuth consent screen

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
├── screens/                  # Auth screens
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   └── profile_screen.dart
├── services/                 # Firebase services
│   └── auth_service.dart
├── models/                   # Data models
└── widgets/                  # Reusable widgets
```

## Key Dependencies

- **firebase_core** - Firebase initialization
- **firebase_auth** - Firebase authentication
- **google_sign_in** - Google authentication
- **provider** - State management

## Firebase Configuration

### Authentication Rules
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /users/{userId}/{allPaths=**} {
      allow read, write: if request.auth.uid == userId;
    }
  }
}
```

### Firestore Rules
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
  }
}
```

## Usage Example

### Sign Up
```dart
await AuthService().signUp(email, password);
```

### Sign In
```dart
await AuthService().signIn(email, password);
```

### Google Sign In
```dart
await AuthService().signInWithGoogle();
```

### Sign Out
```dart
await AuthService().signOut();
```

## Security Best Practices

1. **Never hardcode credentials** - Use Firebase console for configuration
2. **Validate user input** - Check email format and password strength
3. **Use HTTPS only** - All Firebase connections are encrypted
4. **Implement rate limiting** - Prevent brute force attacks
5. **Secure storage** - Store tokens securely on device

## Troubleshooting

### Google Sign-In Not Working
- Verify SHA-1 fingerprint in Firebase console
- Check Google Cloud Console OAuth consent screen

### Firebase Connection Issues
- Ensure google-services.json is properly placed
- Check Firebase project settings
- Verify internet connectivity

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
