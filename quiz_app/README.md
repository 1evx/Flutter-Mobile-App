# Quiz App

A simple and engaging Flutter quiz application where users can test their knowledge through interactive quizzes.

## Features

- 🎯 **Quiz Questions** - Interactive quiz interface
- 📊 **Score Tracking** - Track user scores and progress
- ⏱️ **Timer Support** - Optional timed quizzes
- 🎨 **Material Design** - Clean and modern UI
- 📱 **Responsive Design** - Works on all screen sizes

## Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / Xcode
- Git

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd quiz_app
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
├── screens/                  # Quiz screens
├── models/                   # Question and quiz models
├── widgets/                  # Reusable widgets
└── utils/                    # Utility functions

assets/
└── images/                   # App images
```

## Dependencies

- **flutter** - Flutter SDK

## Features Details

### Quiz Questions
- Multiple choice format
- Immediate feedback
- Progress tracking

### Scoring System
- Points per correct answer
- Leaderboard integration (optional)
- Performance analytics

### User Experience
- Smooth animations
- Intuitive navigation
- Clear visual feedback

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

## Future Enhancements

- [ ] Add difficulty levels
- [ ] Implement timed quizzes
- [ ] Add category filtering
- [ ] Leaderboard system
- [ ] Offline quiz data
- [ ] Custom quiz creation

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
