## 0.0.1-alpha.1 - 2021/01/25

* Initial pre-release


## 0.1.0-nullsafety.1 - 2021/05/08

* Null-safety
* Minor API tweaks:
    * `sectionHeader` and `sectionFooter` moved their string parameters into optional named parameters instead
        ```dart
        Widget sectionHeader(BuildContext context, {Key? key, String? header, Map<String, dynamic>? extraInfo})
        Widget sectionFooter(BuildContext context, {Key? key, String? footer, Map<String, dynamic>? extraInfo})
        ```


## 0.1.0-nullsafety.2 - 2021/05/10

* Added a missing `?`
* Minor code/comment clean up


## 0.3.0 - 2025/05/30

### Notes:
  * Updated required SDK version: `>=3.6.0 <4.0.0`
  * Updated required Flutter version: `>=3.27.0`
  * Updated dependencies
  * Updated various deprecated API's to their current replacements
  * Updated build scripts (Gradle etc)
  * Dropped `-nullsafety` pre-release tag in the version number

### Additions:

#### Extensions:


## 0.4.0 - 2025/05/30

### Breaking Changes:
  * Changed enum members to be lowerCamelCase (see: https://dart.dev/tools/linter-rules/constant_identifier_names)

### Notes:
  * Static analyis updates/clean up

### Additions:

#### Extensions:


## 0.5.0 - 2025/10/15

### Notes:
  * Bumped dependencies
  * Bumped sdk requirements to `>=3.8.0 <4.0.0`

### Additions:

#### Extensions:


## 0.6.0 - 2026/12/12

### Breaking Changes:
  * Migrated to Flutter 3.50: replaced the deprecated `package:flutter/material.dart` and `package:flutter/cupertino.dart` imports with [`material_ui`](https://pub.dev/packages/material_ui) and [`cupertino_ui`](https://pub.dev/packages/cupertino_ui). Apps using this package must migrate to `material_ui`/`cupertino_ui` at the same time, since their `ThemeData`, `Theme` and widgets are different types from `flutter/material`'s.
  * Raised the minimum requirements: Dart sdk `>=3.14.0 <4.0.0`, Flutter `>=3.50.0`
  * The skins now take their colours from the app's theme instead of fixed values, so the settings screen matches your app in light and dark mode. `MaterialSettingsSkin` and `DefaultSkin` use the theme's `ColorScheme`; `CupertinoSettingsSkin` uses the iOS system colours for the theme's brightness, tinted with the `CupertinoTheme`'s primary colour. Apps will see their own colours instead of the old fixed blues and greys.
  * `SettingsSkinDelegate.primaryColor` now takes a `BuildContext`: `primaryColor(context, {widgetStates})`
  * `MaterialDarkSettingsSkin` and `CupertinoDarkSettingsSkin` now only force the dark variant of the theme's colours; with a dark theme, `MaterialSettingsSkin` and `CupertinoSettingsSkin` are already dark

### Notes:
  * Added `material_ui: ^1.11.1` and `cupertino_ui: ^1.1.7` dependencies
  * Added skin hooks for theming: `DefaultSkin.colorScheme(context)` (the scheme the Material colours come from), `CupertinoSettingsSkin.brightness(context)` and `resolveColor(context, color)`, and `buttonTextColor(context, type: …)` for `ButtonSettingsCell` text (destructive buttons now use the theme's error colour or iOS's system red)
  * Disabled content now uses Material's standard 38% opacity
  * `CupertinoSettingsSkin` subtitles now use iOS's secondary label grey in a normal weight instead of a light one, so the smaller grey text stays readable
  * Removed the `MaterialSettingsSkin` colour methods that duplicated `DefaultSkin`'s
  * Replaced the deprecated `Switch.activeColor` with `activeThumbColor`
  * Fixed the skins' `keyline()`: it now sizes itself from its parent's width instead of the screen width, so it no longer overflows on devices with a horizontal safe-area inset, and it can't go negative (`BoxConstraints has a negative minimum width`) when the first frame reports a width of 0 (seen on Flutter 3.50 Android). Added regression tests.
  * Used null-aware collection elements (`?accessoryWidget`) to satisfy the `use_null_aware_elements` lint
  * Example app: updated the Android toolchain to Gradle 9.5.0, Android Gradle Plugin 9.3.3 and Kotlin 2.4.20, migrated to Built-in Kotlin, raised its minimums to Java 17 and iOS 15.0 (matching Flutter 3.50's templates), and bumped `shared_preferences` to `^2.5.6`
  * Example app (iOS): applied Flutter 3.50's Swift Package Manager and UIScene lifecycle migrations, and removed CocoaPods (all plugins now come via Swift Package Manager; CocoaPods trunk is read-only)
  * Example app: added Linux, macOS, Windows and web runners, and fixed a blank screen on the web (it used `dart:io`'s `Platform.isIOS`, which throws there; it now uses `defaultTargetPlatform`). The example now starts in the Cupertino look on macOS as well as iOS, and in Material elsewhere. It now sets light and dark themes (seeded from blue) and switches between them, so its alerts, sub-page and back button follow light and dark mode too. Its screens now run to the bottom edge, with the last row still scrolling clear of the home indicator
  * README: added a Requirements section, and marked every platform as tested: Android, iOS, Linux, macOS, Windows and the web (JavaScript and WebAssembly)
