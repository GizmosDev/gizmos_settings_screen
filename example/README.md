# example

An example Flutter project to showcase the `gizmos_settings_screen` package.

## Requirements

- Dart SDK `>=3.14.0 <4.0.0`
- Flutter `>=3.50.0`
- Android: Gradle 9.5.0, Android Gradle Plugin 9.3.3, Kotlin 2.4.20 (Built-in Kotlin), JDK 17 or later. Targets SDK 36, minimum SDK 29.
- iOS: 15.0 or later
- Linux, macOS, Windows and web runners are included too, for example `flutter run -d linux` or `flutter run -d chrome`.

The example starts in the Cupertino look on iOS and macOS, and in the Material look everywhere else; the "Switch to …" buttons at the top change the look and switch between light and dark. The skins take their colours from the app's theme, so light and dark mode are just the `theme` and `darkTheme` set in `lib/main.dart`.

The Android app has `dev` and `prod` flavors, so pass one when running it, for example `flutter run --flavor dev`.
