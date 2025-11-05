# Music App - README

## 🎵 Flutter Music Application

A comprehensive music streaming and offline player application built with Flutter, featuring a clean architecture and modern UI.

## ✨ Features

- **Music Streaming**: Stream music online via API
- **Offline Playback**: Download tracks and listen offline
- **User Authentication**: Login and sync across devices
- **Multi-language Support**: English and Vietnamese (i18n)
- **Modern UI**: Beautiful, responsive interface with dark/light themes
- **Background Playback**: Listen while using other apps
- **Playlist Management**: Create and manage custom playlists
- **Search**: Find your favorite tracks, artists, and albums
- **Library**: Organize your music collection
- **Download Manager**: Track download progress

## 🏗️ Architecture

This app follows a **feature-first architecture** with clear separation of concerns:

```
lib/
├── bootstrap/          # App initialization
├── src/
│   ├── core/          # Core infrastructure (config, routing, theme, DI)
│   ├── data/          # Data layer (models, DTOs, repositories, data sources)
│   ├── services/      # Services (audio, download, network, auth)
│   ├── features/      # Feature modules
│   │   ├── auth/      # Authentication
│   │   ├── home/      # Home screen
│   │   ├── search/    # Search functionality
│   │   ├── player/    # Music player
│   │   ├── downloads/ # Download management
│   │   ├── library/   # Music library
│   │   ├── settings/  # App settings
│   │   └── sync/      # Cloud sync
│   ├── widgets/       # Shared widgets
│   ├── extensions/    # Dart extensions
│   └── localization/  # i18n support
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- iOS development tools (for iOS builds)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd Liam-Mp3
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run code generation:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Running the App

#### Development Environment
```bash
flutter run --target lib/main_dev.dart
```

#### Staging Environment
```bash
flutter run --target lib/main_staging.dart
```

#### Production Environment
```bash
flutter run --target lib/main_prod.dart
```

## 📦 Dependencies

### Core
- `flutter_riverpod` - State management
- `go_router` - Routing and navigation
- `get_it` - Dependency injection
- `dio` - HTTP client

### Audio
- `just_audio` - Audio playback
- `audio_service` - Background audio
- `just_audio_background` - Background notifications

### Storage
- `shared_preferences` - Simple key-value storage
- `hive` - Local database
- `drift` - SQLite wrapper

### UI
- `cached_network_image` - Image caching
- `shimmer` - Loading animations
- `lottie` - Vector animations

### Utilities
- `connectivity_plus` - Network status
- `path_provider` - File paths
- `permission_handler` - Runtime permissions

## 🎨 Theming

The app supports both light and dark themes. Users can switch between:
- Light Mode
- Dark Mode
- System Default

## 🌍 Localization

Supported languages:
- English (en)
- Vietnamese (vi)

Translation files are located in `assets/translations/`

## 🔧 Configuration

Environment configurations are stored in `build_scripts/flavors/`:
- `dev.json` - Development settings
- `staging.json` - Staging settings
- `prod.json` - Production settings

## 📱 Features in Detail

### Authentication
- Email/password login
- User registration
- Profile management
- Session persistence

### Music Player
- Play/Pause controls
- Skip forward/backward
- Shuffle and repeat modes
- Progress seeking
- Background playback
- Lock screen controls

### Downloads
- Download tracks for offline use
- Track download progress
- Manage downloaded files
- Storage optimization

### Search
- Real-time search
- Search by track, artist, album
- Search history

### Library
- Favorites collection
- Recently played
- Custom playlists
- Albums and artists

### Settings
- Theme selection
- Language preferences
- Cache management
- Account settings

## 🧪 Testing

Run tests:
```bash
flutter test
```

Run integration tests:
```bash
flutter test integration_test
```

## 📝 Code Generation

The project uses code generation for:
- JSON serialization
- Freezed models
- Riverpod providers

Generate code:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch for changes:
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

## 🔐 API Configuration

Update API endpoints in `lib/src/core/config/app_config.dart` for each environment.

## 📄 License

This project is licensed under the MIT License.

## 👥 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📧 Contact

For questions or support, please contact the development team.

---

Built with ❤️ using Flutter
