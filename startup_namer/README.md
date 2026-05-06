# Startup Namer

A Flutter learning project that generates startup names using an infinite list view with favorites functionality.

## Features

- 💡 **Generate Names** - Create random startup names
- ❤️ **Favorites** - Save favorite names
- 📋 **Infinite List** - Scrollable list with auto-loading
- 🎨 **Material Design** - Modern Material UI
- 💾 **Persistent Storage** - Save favorites locally
- 📱 **Responsive** - Works on all screen sizes

## Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / Xcode
- Git

## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd startup_namer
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
├── screens/                  # Home and favorites screens
├── widgets/                  # List tiles and components
└── services/                 # Name generation service
```

## Dependencies

- **flutter** - Flutter SDK
- **english_words** - Word generation library

## Features

### Generate Names
The app uses the `english_words` package to generate random startup names by combining adjectives and nouns.

```dart
final suggestions = <WordPair>[];
var i = 0;
while (i < 1000) {
  suggestions.add(generateWordPair());
  i++;
}
```

### Save Favorites
Click the heart icon to add names to your favorites list.

```dart
if (alreadySaved) {
  _saved.remove(pair);
} else {
  _saved.add(pair);
}
```

### View Favorites
Navigate to the "Saved" tab to view all your favorite names.

## Code Example

```dart
class RandomWords extends StatefulWidget {
  @override
  State<RandomWords> createState() => _RandomWordsState();
}

class _RandomWordsState extends State<RandomWords> {
  final _suggestions = <WordPair>[];
  final _saved = <WordPair>{};
  final _biggerFont = const TextStyle(fontSize: 18);

  void _pushSaved() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          final tiles = _saved.map(
            (pair) => ListTile(
              title: Text(
                pair.asPascalCase,
                style: _biggerFont,
              ),
            ),
          );
          return Scaffold(
            appBar: AppBar(title: const Text('Saved Suggestions')),
            body: ListView(children: tiles.toList()),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Startup Name Generator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: _pushSaved,
            tooltip: 'Saved Suggestions',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemBuilder: (context, i) {
          if (i.isOdd) return const Divider();
          final index = i ~/ 2;
          if (index >= _suggestions.length) {
            _suggestions.addAll(generateWordPairs().take(10));
          }
          return _buildRow(_suggestions[index]);
        },
      ),
    );
  }

  Widget _buildRow(WordPair pair) {
    final alreadySaved = _saved.contains(pair);
    return ListTile(
      title: Text(
        pair.asPascalCase,
        style: _biggerFont,
      ),
      trailing: Icon(
        alreadySaved ? Icons.favorite : Icons.favorite_border,
        color: alreadySaved ? Colors.red : null,
      ),
      onTap: () {
        setState(() {
          if (alreadySaved) {
            _saved.remove(pair);
          } else {
            _saved.add(pair);
          }
        });
      },
    );
  }
}
```

## Learning Resources

- [Flutter Codelabs](https://docs.flutter.dev/codelabs)
- [Write Your First Flutter App](https://docs.flutter.dev/get-started/codelab)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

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
