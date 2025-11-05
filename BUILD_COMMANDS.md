# Build and Run Commands

## Development
flutter run --target lib/main_dev.dart

## Staging  
flutter run --target lib/main_staging.dart

## Production
flutter run --target lib/main_prod.dart

## Build APK (Android)
flutter build apk --target lib/main_prod.dart --release

## Build iOS
flutter build ios --target lib/main_prod.dart --release

## Code Generation
flutter pub run build_runner build --delete-conflicting-outputs

## Clean and Get Packages
flutter clean && flutter pub get
