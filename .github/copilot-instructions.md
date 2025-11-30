## Quick context for AI coding agents

- **Project type:** Flutter app (multi-platform: Android, iOS, macOS, web, Linux, Windows). Key entry is `lib/main.dart`.
- **Language & SDK:** Dart, Flutter. `pubspec.yaml` requires Dart SDK `^3.10.0` and uses `flutter_lints`.
- **Small app structure:** UI/theme code is in `lib/` (example: `lib/config/theme/app_theme.dart`). The app uses Material 3 (`useMaterial3: true`) and a `ThemeData` seeded from `colorThemes[0]`.

## What to prioritize when editing

- Preserve platform folders (`android/`, `ios/`, `macos/`, `web/`, `linux/`, `windows/`). Changes to build files (Gradle/Xcode) must be minimal and tested on the corresponding platform.
- Keep small, focused edits to `lib/` components. `lib/main.dart` wires the app: changing `AppTheme` or the `home` widget directly affects behavior and appearance.
- Follow the existing linting convention: `flutter_lints` is enabled in `pubspec.yaml` and `analysis_options.yaml`.

## Useful file references/examples

- App theme: `lib/config/theme/app_theme.dart` — update `colorThemes[0]` to change the seed color.
- UI entry: `lib/main.dart` — uses `MaterialApp`, `AppTheme().theme()`, and a simple `Scaffold` with a `FilledButton.tonal` example.
- Tests: `test/widget_test.dart` — run `flutter test` to validate widget-level changes.

## Build / run / test commands

Use the Flutter SDK installed on the runner/developer machine. Common commands:

```bash
# fetch dependencies
flutter pub get

# run on default device (or specify device id)
flutter run -d <device-id>

# run tests
flutter test

# build artifacts
flutter build apk        # Android
flutter build ios        # iOS (requires Xcode)
flutter build macos      # macOS (requires Xcode)
flutter build web        # Web
```

Notes: iOS/macOS builds require configured Xcode and code signing. Android build modifications are in `android/` and `app/build.gradle.kts`.

## Patterns and conventions observed

- Material 3 theme seeded from `colorThemes` array in `lib/config/theme/app_theme.dart`.
- Prefer `const` constructors for widgets when possible (example `const MyApp()` in `lib/main.dart`).
- Keep widget behavior simple and declarative; the sample uses small stateless widgets and basic `Scaffold` layout.

## Integration points / external deps

- No 3rd-party packages beyond `cupertino_icons` in `pubspec.yaml` at present. When adding packages, update `pubspec.yaml` and run `flutter pub get`.
- Platform channels / native plugins: the repository has platform folders prepared (generated plugin registrants exist), so be cautious when changing plugin registration or build settings.

## When to ask for human review

- Changes to `android/`, `ios/`, or macOS build files (Gradle, Xcode project) — require a developer with platform tooling to verify.
- Adding new native dependencies or changing signing/configuration for iOS/macOS.

## Short examples to show typical edits

- Change theme seed color (quick): edit `lib/config/theme/app_theme.dart`, replace `colorThemes[0]` value.

- Modify the main screen: edit `lib/main.dart` `home: Scaffold(...)` to swap widgets or add routes.

If anything is unclear or you want this file to include more CI or contributor guidance, say what areas to expand.
