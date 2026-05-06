# Flutter Projects Collection

A comprehensive collection of Flutter applications demonstrating various features, integrations, and best practices including Firebase, Google Maps, state management, and more.

## 📋 Table of Contents

- [Projects Overview](#projects-overview)
- [Quick Start](#quick-start)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Common Dependencies](#common-dependencies)
- [Firebase Setup](#firebase-setup)
- [Contributing](#contributing)

## 🚀 Projects Overview

### Main Applications

| Project | Description | Key Features |
|---------|-------------|--------------|
| **[folks_app](./folks_app/)** | Comprehensive people management app | Firebase Auth, Google Maps, Real-time Database, Image Management |
| **[folks_management](./folks_management/)** | Team & media management system | Video Player, PDF Viewer, File Management, Real-time Sync |
| **[food_reviews](./food_reviews/)** | Food review and rating platform | Reviews, Ratings, Restaurant Directory |
| **[quiz_app](./quiz_app/)** | Interactive quiz application | Quiz Engine, Score Tracking, Animations |
| **[map_application](./map_application/)** | Advanced maps application | Google Maps, Location Services, Route Planning |

### Sample/Learning Projects

| Project | Description | Purpose |
|---------|-------------|---------|
| **[sample_firebase_auth](./sample_firebase_auth/)** | Firebase authentication example | Learn Firebase Auth & Google Sign-In |
| **[sample_firebase_crud](./sample_firebase_crud/)** | Firestore CRUD operations | Learn Database Operations |
| **[sample_firebase_backend](./sample_firebase_backend/)** | Firebase backend integration | Learn Firebase Services Integration |
| **[sample_google_map](./sample_google_map/)** | Google Maps basics | Learn Maps Implementation |
| **[startup_namer](./startup_namer/)** | Name generator with favorites | Flutter Fundamentals & Navigation |

## ⚡ Quick Start

### Clone Repository
```bash
git clone <repository-url>
cd Flutter\ Project
```

### Install Dependencies (All Projects)
```bash
# Install for a specific project
cd <project-name>
flutter pub get

# Or use a script to install all
for dir in */; do
  cd "$dir"
  flutter pub get
  cd ..
done
```

### Run a Project
```bash
cd <project-name>
flutter run
```

## 📁 Project Structure

```
Flutter Project/
├── folks_app/                    # Main people management app
│   ├── lib/
│   ├── assets/
│   ├── pubspec.yaml
│   └── README.md
├── folks_management/             # Team & media management
│   ├── lib/
│   ├── assets/
│   ├── pubspec.yaml
│   └── README.md
├── food_reviews/                 # Food review app
│   ├── lib/
│   ├── assets/
│   ├── pubspec.yaml
│   └── README.md
├── quiz_app/                     # Quiz application
│   ├── lib/
│   ├── assets/
│   ├── pubspec.yaml
│   └── README.md
├── map_application/              # Maps application
│   ├── lib/
│   ├── pubspec.yaml
│   └── README.md
├── sample_firebase_auth/         # Auth sample
│   ├── lib/
│   ├── pubspec.yaml
│   └── README.md
├── sample_firebase_crud/         # CRUD sample
│   ├── lib/
│   ├── pubspec.yaml
│   └── README.md
├── sample_firebase_backend/      # Backend sample
│   ├── lib/
│   ├── pubspec.yaml
│   └── README.md
├── sample_google_map/            # Maps sample
│   ├── lib/
│   ├── pubspec.yaml
│   └── README.md
├── startup_namer/                # Learning project
│   ├── lib/
│   ├── assets/
│   ├── pubspec.yaml
│   └── README.md
└── README.md                     # This file
```

## 📋 Prerequisites

All projects require:

- **Flutter SDK** - 3.7.2 or higher
- **Dart SDK** - Latest stable version
- **Android Studio** or **Xcode** (for building)
- **Git** - For version control

### Platform-Specific Requirements

#### Android
- Android SDK 21 or higher
- Android Studio with Android SDK tools
- Gradle

#### iOS
- Xcode 12 or higher
- iOS deployment target 11.0+
- CocoaPods

## 🔧 Installation

### 1. Install Flutter
```bash
# Download Flutter from https://flutter.dev/docs/get-started/install
# Add to PATH
export PATH="$PATH:/path/to/flutter/bin"

# Verify installation
flutter --version
flutter doctor
```

### 2. Clone and Setup

```bash
# Clone repository
git clone <repository-url>
cd Flutter\ Project

# Get dependencies for all projects
flutter pub get
```

### 3. Configure Platform-Specific Files

#### For Firebase Projects (folks_app, folks_management, etc.):

**Android:**
1. Download `google-services.json` from Firebase Console
2. Place in `<project>/android/app/`

**iOS:**
1. Download `GoogleService-Info.plist` from Firebase Console
2. Place in `<project>/ios/Runner/`

#### For Google Maps Projects:

1. Get API key from [Google Cloud Console](https://console.cloud.google.com)
2. Add to `android/app/src/main/AndroidManifest.xml`
3. Add to `ios/Runner/Info.plist`

## 📦 Common Dependencies

### Firebase Ecosystem
```yaml
firebase_core:      ^3.4.0+    # Firebase initialization
firebase_auth:      ^5.6.0+    # Authentication
cloud_firestore:    ^5.6.9+    # Real-time database
firebase_storage:   ^12.2.0+   # Cloud storage
firebase_messaging: ^14.x       # Push notifications
firebase_analytics: ^10.x       # Analytics
```

### State Management
```yaml
provider:           ^6.1.2      # Popular state management
```

### Maps & Location
```yaml
google_maps_flutter: ^2.6.1+    # Google Maps
location:           ^4.x        # Device location
geocoding:          ^3.0.0+     # Address geocoding
```

### UI/UX
```yaml
google_fonts:       ^6.2.1      # Custom fonts
curved_navigation_bar: ^1.0.6   # Bottom navigation
flutter_slidable:   ^3.1.1      # Slide actions
smooth_page_indicator: ^1.2.0   # Page indicators
table_calendar:     ^3.1.2      # Calendar widget
```

### Media Handling
```yaml
image_picker:       ^1.1.2      # Image selection
video_player:       ^2.9.5      # Video playback
flick_video_player: ^0.9.0      # Enhanced video player
file_picker:        ^10.2.0     # File selection
flutter_cached_pdfview: ^0.4.3  # PDF viewing
```

## 🔐 Firebase Setup

### 1. Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create new project
3. Enable required services:
   - Authentication
   - Cloud Firestore
   - Storage
   - Cloud Messaging

### 2. Configure Authentication

**Email/Password:**
- Enable in Authentication → Sign-in method

**Google Sign-In:**
- Enable in Authentication → Sign-in method
- Configure OAuth consent screen

### 3. Create Security Rules

**Firestore:**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

**Storage:**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### 4. Download Configuration Files

**Android:**
- Download `google-services.json` → `android/app/`

**iOS:**
- Download `GoogleService-Info.plist` → `ios/Runner/`

## 🛠️ Development Workflows

### Code Analysis
```bash
flutter analyze
```

### Run Tests
```bash
flutter test
```

### Format Code
```bash
dart format lib/
```

### Build Release Apk
```bash
flutter build apk --release
```

### Build Release iOS
```bash
flutter build ios --release
```

## 📚 Learning Path

Recommended order for learning:

1. **[startup_namer](./startup_namer/)** - Flutter basics
2. **[quiz_app](./quiz_app/)** - State management & navigation
3. **[food_reviews](./food_reviews/)** - Basic data handling
4. **[sample_google_map](./sample_google_map/)** - Maps integration
5. **[sample_firebase_auth](./sample_firebase_auth/)** - Firebase authentication
6. **[sample_firebase_crud](./sample_firebase_crud/)** - Database operations
7. **[map_application](./map_application/)** - Advanced maps
8. **[folks_app](./folks_app/)** - Full-featured app
9. **[folks_management](./folks_management/)** - Complex app with media

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Contribution Guidelines

- Follow Dart/Flutter code style guidelines
- Test your changes thoroughly
- Update documentation as needed
- Keep commits atomic and descriptive
- Add comments for complex logic

## 📄 License

This project collection is licensed under the MIT License - see LICENSE file for details.

## 🆘 Support & Resources

### Documentation
- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Google Maps Documentation](https://developers.google.com/maps/documentation)
- [Dart Documentation](https://dart.dev/guides)

### Community
- [Flutter Community](https://flutter.dev/community)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
- [Reddit r/Flutter](https://www.reddit.com/r/Flutter/)

### Issues & Questions
For issues with specific projects, please open an issue in the relevant project directory or contact the development team.

## 👨‍💻 Project Maintainers

- Development Team
- Contributors welcome!

---

**Last Updated:** May 6, 2026

For detailed information about each project, see the individual README.md files in each project directory.
