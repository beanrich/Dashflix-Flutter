# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Dashflix is a Flutter mobile application that supports Android and iOS platforms. It's a media streaming app with multi-language support (English, Simplified Chinese, Traditional Chinese) and social authentication features.

## Development Commands

### Running the App
```bash
# Run on Android
flutter run

# Run on iOS
flutter run

# Run with hot reload
flutter run --hot

# Launch Android emulator (requires path update for your machine)
./script/launchAndroidSimulator.sh

# Launch iOS simulator
./script/launchiOSSimulator.sh
```

### Build Commands
```bash
# Build for Android
flutter build apk

# Build for iOS
flutter build ios

# Build for release
flutter build apk --release
flutter build ios --release
```

### Testing and Code Quality
```bash
# Run tests
flutter test

# Analyze code (lint)
flutter analyze

# Format code
flutter format .

# Check dependencies
flutter pub deps
```

### Dependency Management
```bash
# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade
```

## Architecture

### Project Structure
- `lib/main.dart` - App entry point with GetX navigation and multi-language setup
- `lib/config.dart` - Environment configuration (UAT/Production), API keys, OAuth settings
- `lib/root/` - Main app modules organized by feature:
  - `home/` - Home page with content listings
  - `profile/` - User profile and settings
  - `store/` - In-app store functionality
  - `reward/` - Rewards system
  - `shorts/` - Short video content
  - `test/` - Development testing utilities
- `lib/apis/` - API layer with base HTTP client and interface definitions
- `lib/models/` - Data models and DTOs
- `lib/utils/` - Shared utilities (fonts, colors, extensions, navigation)
- `lib/l10n/` - Internationalization files

### Key Technologies
- **State Management**: GetX (Get package)
- **Navigation**: GetX Router
- **Internationalization**: Flutter's built-in i18n with custom AppLocalizations
- **HTTP Client**: Standard Dart http package
- **Authentication**: 
  - Google Sign-In (google_sign_in)
  - Apple Sign In (sign_in_with_apple)
  - Facebook Auth (flutter_facebook_auth)
- **Logging**: Logger package
- **Device Info**: device_info_plus

### Configuration Management
The app uses environment-based configuration in `lib/config.dart`:
- `IS_UAT_MODE` - Toggles between UAT and production environments
- UAT API: `http://c66-dashflix-api.dgfat.com/`
- Production API: `https://api.going-mars.com/apis`
- OAuth credentials for Google, Apple, and Facebook authentication

### Main App Flow
1. App launches through `main.dart` with GetMaterialApp
2. Routes to `RootPage` which contains bottom navigation
3. Six main sections: Home, Shorts, Rewards, Store, Profile, and Test
4. Device login happens automatically on app initialization
5. Test page (`lib/root/test/test.dart`) provides development utilities for testing OAuth flows and API endpoints

### Authentication Flow
- Device-based login on app start
- Optional social authentication (Google, Apple, Facebook)
- Session management through API layer
- Platform-specific handling for OAuth (especially Google Sign-In on Android vs iOS)

## Development Notes

- The app includes a dedicated Test page for development that provides quick access to API testing and OAuth flows
- Multi-platform builds require platform-specific setup for OAuth providers
- The codebase uses Chinese comments and some UI text, indicating a Chinese-speaking development team
- Environment switching is controlled via `IS_UAT_MODE` boolean in config