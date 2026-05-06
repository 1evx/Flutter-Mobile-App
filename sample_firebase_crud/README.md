# Sample Firebase CRUD

A Flutter sample application demonstrating Create, Read, Update, Delete (CRUD) operations using Firebase Firestore.

## Features

- ➕ **Create** - Add new documents to Firestore
- 👁️ **Read** - Retrieve and display data from Firestore
- ✏️ **Update** - Modify existing documents
- 🗑️ **Delete** - Remove documents from Firestore
- 🔄 **Real-time Sync** - Live updates using Firestore listeners
- 🔐 **Authentication** - Secure data access with Firebase Auth
- 📱 **Responsive UI** - Material Design interface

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
   cd sample_firebase_crud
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

4. **Enable Firestore:**
   - Create a Firestore database in Firebase console
   - Configure security rules
   - Enable Firebase Authentication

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
│   ├── home_screen.dart
│   ├── add_item_screen.dart
│   └── edit_item_screen.dart
├── services/                 # Firestore services
│   └── firestore_service.dart
├── models/                   # Data models
│   └── item_model.dart
└── widgets/                  # Reusable widgets
```

## Key Dependencies

- **firebase_core** - Firebase initialization
- **cloud_firestore** - Firestore database
- **firebase_auth** - Firebase authentication
- **provider** - State management

## Firebase Configuration

### Firestore Rules
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /items/{itemId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth.uid == resource.data.userId;
    }
  }
}
```

## CRUD Operations

### Create
```dart
await FirestoreService().addItem(item);
```

### Read
```dart
List<Item> items = await FirestoreService().getItems();
```

### Update
```dart
await FirestoreService().updateItem(itemId, updatedItem);
```

### Delete
```dart
await FirestoreService().deleteItem(itemId);
```

### Real-time Listener
```dart
FirestoreService().getItemsStream().listen((items) {
  // Handle real-time updates
});
```

## Data Model Example

```dart
class Item {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final String userId;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.userId,
  });
}
```

## Best Practices

1. **Batch Operations** - Use batch writes for multiple updates
2. **Pagination** - Implement pagination for large datasets
3. **Error Handling** - Handle Firestore errors gracefully
4. **Indexing** - Create composite indexes for complex queries
5. **Offline Support** - Enable offline persistence
6. **Security Rules** - Always validate data access

## Offline Support

Enable offline persistence in your app:

```dart
await FirebaseFirestore.instance.enableNetwork();
```

## Performance Tips

- Use queries with filters instead of fetching all data
- Limit the number of documents per query
- Use field indexing for frequently queried fields
- Implement pagination for large datasets
- Cache data locally when possible

## Contributing

1. Create a feature branch (`git checkout -b feature/feature-name`)
2. Commit your changes (`git commit -m 'Add feature'`)
3. Push to the branch (`git push origin feature/feature-name`)
4. Open a Pull Request

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please open an issue on GitHub or contact the development team.
