# Food Reviews

A Flutter application for users to browse, review, and rate food items and restaurants.

## Features

- ⭐ **Food Reviews** - Read and write detailed reviews
- 📝 **Rating System** - Rate food and restaurants
- 🍽️ **Restaurant Directory** - Browse available restaurants
- 🎨 **Material Design** - Modern and intuitive UI
- 📱 **Cross-Platform** - Works on Android, iOS, Web, and Desktop

## Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / Xcode
- Git

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd food_reviews
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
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
├── screens/                  # UI screens
├── models/                   # Data models
├── widgets/                  # Reusable widgets
└── utils/                    # Utility functions
```

## Dependencies

- **flutter** - Flutter SDK
- **cupertino_icons** (^1.0.8) - iOS style icons

## Development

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

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
