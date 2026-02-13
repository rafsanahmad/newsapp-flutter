# News App

A simple Flutter application that fetches and displays today's news from NewsAPI.org.

## Features

- 📰 View today's top headlines
- 🔍 News detail view with full article information
- 🌓 Light and dark theme support
- 🔄 Pull-to-refresh functionality
- 📱 Responsive design for Android, iOS, and Web
- ✅ Unit tests and integration tests

## Requirements

- Flutter SDK >=3.0.0
- Dart SDK >=3.0.0
- NewsAPI.org API key (free tier available)

## Setup Instructions

### 1. Clone the repository

```bash
git clone <repository-url>
cd Flutter-simple-app
```

### 2. Get Flutter dependencies

```bash
flutter pub get
```

### 3. Configure NewsAPI Key

To build the app, you will need to provide your own API key from [NewsAPI.org](https://newsapi.org/).

1. Open the `lib/core/constants/api_constants.dart` file.
2. Locate the `apiKey` constant.
3. Replace the placeholder value `'YOUR_API_KEY'` with your actual API key.

```dart
// lib/core/constants/api_constants.dart

// Before
static const String apiKey = 'YOUR_API_KEY';

// After (example)
static const String apiKey = 'ab123cd45678ef9012ab3456cd7890ef';
```

### 4. Generate mock files for tests (if needed)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Run the app

#### Android/iOS
```bash
flutter run
```

#### Web
```bash
flutter run -d chrome
```

#### Specific device
```bash
flutter devices  # List available devices
flutter run -d <device-id>
```

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   ├── router/
│   │   └── app_router.dart
│   └── theme/
│       └── app_theme.dart
├── features/
│   └── news/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── news_remote_datasource.dart
│       │   └── repositories/
│       │       └── news_repository.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── news_article.dart
│       │   └── repositories/
│       │       └── news_repository.dart
│       └── presentation/
│           ├── pages/
│           │   ├── news_list_page.dart
│           │   └── news_detail_page.dart
│           ├── providers/
│           │   └── news_provider.dart
│           └── widgets/
│               ├── news_list_item.dart
│               ├── news_loading_widget.dart
│               └── news_error_widget.dart
└── main.dart

test/
└── features/
    └── news/
        ├── data/
        │   └── datasources/
        │       └── news_remote_datasource_test.dart
        └── presentation/
            └── providers/
                └── news_provider_test.dart

integration_test/
└── app_test.dart
```

## Architecture

This app follows **Clean Architecture** principles with a **feature-based folder structure**:

- **Domain Layer**: Contains business logic and entities
- **Data Layer**: Handles data sources and repositories
- **Presentation Layer**: UI components, pages, and state management

### State Management

Uses **Provider** for state management, following Flutter best practices.

### Navigation

Uses **go_router** for declarative routing and navigation.

## Testing

### Run unit tests

```bash
flutter test
```

### Run integration tests

```bash
flutter test integration_test/app_test.dart
```

### Run tests with coverage

```bash
flutter test --coverage
```

## Building for Production

### Android

```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

### Web

```bash
flutter build web --release
```

## Dependencies

- **provider**: State management
- **go_router**: Navigation
- **http**: HTTP client for API calls
- **intl**: Date formatting
- **cached_network_image**: Image caching

## Dev Dependencies

- **flutter_test**: Unit testing
- **integration_test**: Integration testing
- **mockito**: Mocking for tests
- **build_runner**: Code generation

## Notes

- The app uses NewsAPI.org's free tier, which has rate limits
- For production use, consider implementing caching and offline support
- The API key is stored in code for simplicity; consider using environment variables or secure storage for production

## License

This project is open source and available under the MIT License.
