# gizmos_settings_screen

[![badge-pubdev]][pub.dev]
[![badge-repo]][repo]
![github-stars][]

![badge-platforms][]
[![badge-language]][dart.dev]
[![badge-flutter]][flutter.dev]
[![badge-license]][license]

[![badge-sponsors]][cerebral-gardens]
[![badge-githubsponsors]][github-davewoodcom]
[![badge-patreon]][patreon-davewoodx]

[![badge-mastodon]][mastodon-davewoodx]
[![badge-twitter]][twitter-davewoodx]
[![badge-twitter-gizmosdev]][twitter-gizmosdev]

A Flutter package for displaying settings screens (or similar screens). I built this after finding it near impossible to customize the look and feel of the other popular settings screen packages. This package takes a different approach and separates the functionality from the UI customization. This lets you create custom skins to better fit into your existing app. There are skins included for Cupertino and Material, and they take their colours from your app's theme, light or dark, so the settings screen matches your app without you setting any colours. In most cases, you can just pick one and move on to the rest of your app, or subclass one to adjust it.

This package doesn't depend on any specific package for settings storage. In fact, `gizmos_settings_screen` can be used for any type of general purpose cell based list, it's just that settings is the most obvious use case. The example application included uses [`shared_preferences`](https://pub.dev/packages/shared_preferences), but I've also used [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage) in production apps.


## Requirements

| | Minimum |
|---|---|
| Dart SDK | `>=3.14.0 <4.0.0` |
| Flutter | `>=3.50.0` |
| [`material_ui`](https://pub.dev/packages/material_ui) | `^1.11.1` |
| [`cupertino_ui`](https://pub.dev/packages/cupertino_ui) | `^1.1.7` |

To build the included example app on Android you need Gradle 9.5.0, Android Gradle Plugin 9.3.3, Kotlin 2.4.20
(Built-in Kotlin) and JDK 17 or later. The app targets Android SDK 36, with a minimum of SDK 29. On iOS the example
targets iOS 15.0 or later, and on macOS 12.0 or later.

### Supported platforms

| Platform | Supported |
|---|---|
| Android | ✅ |
| iOS | ✅ |
| Linux | ✅ |
| macOS | ✅ |
| Windows | ✅ |
| Web | ✅ |

Tested on every platform: the example app built and run with Flutter 3.50 on Android, iOS, Linux, macOS, Windows and the web (JavaScript and WebAssembly).


## Installation

To use this package, add `gizmos_settings_screen` as a [dependency in your pubspec.yaml file](https://flutter.dev/docs/development/packages-and-plugins/using-packages#adding-a-package-dependency-to-an-app).

```yaml
dependencies:
  gizmos_settings_screen: ^0.6.0
```

## Migrating to 0.6.0 (Flutter 3.50)

Starting with 0.6.0, this package requires Flutter 3.50 or later and uses [`material_ui`](https://pub.dev/packages/material_ui) and [`cupertino_ui`](https://pub.dev/packages/cupertino_ui) instead of the deprecated `package:flutter/material.dart` and `package:flutter/cupertino.dart`. These are separate copies, not re-exports, so your app must migrate to `material_ui`/`cupertino_ui` at the same time. Otherwise the settings screen will read a different `Theme` from your app's, and its types won't match yours. If you set `localizationsDelegates`, use `material_ui`'s `GlobalMaterialLocalizations` and `cupertino_ui`'s `GlobalCupertinoLocalizations`.

```dart
// Before
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

// After
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
```

0.6.0 also changes the skins: they now take their colours from your app's theme (see [Theming](#theming)), so your settings screen will pick up your app's colours. If you subclassed a skin:

* `primaryColor` now takes a `BuildContext`: `primaryColor(context, widgetStates: widgetStates)`.
* To keep fixed colours, override the colour methods you need, or override `colorScheme(context)` to supply a whole scheme.
* `MaterialDarkSettingsSkin` and `CupertinoDarkSettingsSkin` no longer have their own colour overrides; they force the dark variant of the theme's colours. With a dark theme, the plain skins are dark already.

Apps that need to stay on `package:flutter/material.dart` should keep using `gizmos_settings_screen: ^0.5.0`.


## Import the library

```dart
import 'package:gizmos_settings_screen/gizmos_settings_screen.dart';
```


## Usage

Check the included example app for full details. For basic usage, you need to instantiate a `SkinDelegate` using one of the supplied skins, or by create your own subclass of one of the supplied skins. Then customize a `SettingsScreen` by attaching one of more `SettingsSections` configured with one or more `SettingsCell` subclasses. Included subclasses include `DetailsSettingsCell`, `SwitchSettingsCell`, `SliderSettingsCell` and `ButtonSettingsCell`. These will cover most of your basic needs, but it's trivial to create additional subclasses to handle specific options for your app.


## Theming

The skins take their colours from your app's theme, so you set your colours once, in your `ThemeData`:

* `MaterialSettingsSkin` (and `DefaultSkin`) use your theme's `colorScheme`: surfaces, text, the app header, switches, sliders, separators and the button colours all come from it.
* `CupertinoSettingsSkin` uses the iOS system colours (the ones iOS's own Settings app uses), in their light or dark variants to match your theme's brightness. Its tint is your `CupertinoTheme`'s `primaryColor`, or in a `MaterialApp`, `cupertinoOverrideTheme`'s `primaryColor`, or else your `colorScheme.primary`.

Light and dark mode come from your theme too, so one skin covers both: set `theme`, `darkTheme` and `themeMode` on your `MaterialApp`.

```dart
MaterialApp(
  theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
  darkTheme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark)),
  home: SettingsSkin(delegate: MaterialSettingsSkin(), child: SettingsScreen(sections: sections)),
);
```

`MaterialDarkSettingsSkin` and `CupertinoDarkSettingsSkin` are only needed to show a dark settings screen in an app that is otherwise light. To give the settings screen colours of its own, subclass a skin and override `colorScheme(context)` (Material) or `brightness(context)` (Cupertino), or any individual colour method.


## Screenshots

<img src="https://github.com/GizmosDev/gizmos_settings_screen/raw/main/assets/screenshots/screenshot_ios_cupertino_light.png" alt="iOS Light Mode" width="320" height="696" />&nbsp;<img src="https://github.com/GizmosDev/gizmos_settings_screen/raw/main/assets/screenshots/screenshot_ios_cupertino_dark.png" alt="iOS Dark Mode" width="320" height="696" />

<img src="https://github.com/GizmosDev/gizmos_settings_screen/raw/main/assets/screenshots/screenshot_android_material_light.png" alt="Android Light Mode" width="320" height="714" />&nbsp;<img src="https://github.com/GizmosDev/gizmos_settings_screen/raw/main/assets/screenshots/screenshot_android_material_dark.png" alt="Android Dark Mode" width="320" height="714" />


## Example

```dart
// Select the default skin to use
SettingsSkinDelegate skinDelegate = defaultTargetPlatform == TargetPlatform.iOS ? CupertinoSettingsSkin() : MaterialSettingsSkin();

// Return the configured SettingsScreen wrapped in a SettingsSkin with an assigned delegate
return SettingsSkin(
  delegate: skinDelegate,
  child: SettingsScreen(
	sections: [
	  SettingsSection(
		header: 'App Settings',
		footer: 'Your app preferences are set here',
		cells: [
		  DetailsSettingsCell(
			title: 'Informational',
			subtitle: 'Can include simple cells',
			leadingWidget: Icon(
			  Icons.star,
			  color: Colors.blue,
			),
		  ),
		  SwitchSettingsCell(
			title: 'Toggleable option',
			subtitle: 'Uses a switch to set something on or off',
			value: sampleBooleanSetting,
			onPressed: () {
			  setState(() {
				sampleBooleanSetting = !sampleBooleanSetting;
			  });
			},
			onChanged: (bool value) {
			  setState(() {
				sampleBooleanSetting = value;
			  });
			},
		  ),
		  SliderSettingsCell(
			title: 'Fractional option (e.g. Volume)',
			subtitle: 'Uses a slider to adjust a double',
			value: sampleDoubleSetting,
			onChanged: (value) {
			  setState(() {
				sampleDoubleSetting = value;
			  });
			},
		  ),
		  DetailsSettingsCell(
			title: 'Multiple choice option',
			value: preferences.currentOption.description,
			accessoryType: AccessoryType.disclosure,
			onPressed: () async {
			  // Your code goes here
			},
		  ),
		  ButtonSettingsCell(
			type: ButtonType.normal,
			title: 'Check for updates',
			onPressed: () async {
			  // Your code goes here
			},
		  ),
		],
	  ),
	],
  ),
);
```

Please see the example app in this package for a full example.


## Check dependencies

You can check for missing, under-promoted, over-promoted, and unused dependencies using the [`dependency_validator`](https://pub.dev/packages/dependency_validator) package. Install it once, globally:

```shell
dart pub global activate dependency_validator
```

Then run it from the package folder:

```shell
dart pub global run dependency_validator
```

You can upgrade dependencies with the following commands:

```shell
flutter pub upgrade
flutter pub outdated
flutter pub upgrade --major-versions
```

The steps required will depend on details provided by those commands.


## Linting

We use Dart's standard formatter with a line width of 160 characters, set by `page_width` in `analysis_options.yaml`. VS Code formats your Dart files automatically if you have format-on-save turned on. Otherwise, run this command, which picks up the line width from `analysis_options.yaml`:

```shell
dart format .
```

We also use [`yamllint`](https://github.com/adrienverge/yamllint) to keep our `.yaml` files neat and correct. Run the following command to view any issues with our `.yaml` files:

```shell
yamllint .
```

Our rules configuration is in the `.yamllint.yaml` file. If you run `yamllint` from a folder that doesn't have the configuration in it (or a link to it), you can specify to use our config file by executing `yamllint -c ../path/to/.yamllint.yaml`.

## Analysis

VS Code will display hints inline when the dart analyzer detects an issue with the code. You can manually run the analyzer to view all of the issues at once with the command:

```shell
flutter analyze
```

You can then fix the issues manually, or in most cases, use a built-in quick fix to correct the issue. Use the following command to see the issues that can be fixed automatically:

```shell
dart fix --dry-run .
```

And then run this command to apply those fixes if they look ok to you:

```shell
dart fix --apply .
```



## Notes

Please send me suggestions/bug fixes.
   
# [![gizmosdev-logo]][gizmos.dev] gizmos.dev

<!-- Link references -->

[pub.dev]: https://pub.dev/packages/gizmos_settings_screen
[license]: https://github.com/GizmosDev/gizmos_settings_screen/blob/main/LICENSE
[repo]: https://github.com/GizmosDev/gizmos_settings_screen
[badge-repo]: https://img.shields.io/badge/GitHub-gizmos__settings__screen-blue.svg?style=flat
[badge-pubdev]: https://img.shields.io/pub/v/gizmos_settings_screen.svg?label=gizmos_settings_screen
[github-stars]: https://img.shields.io/github/stars/gizmosdev/gizmos_settings_screen?style=social

[gizmos.dev]: https://gizmos.dev/
[gizmosdev-logo]: https://gizmos.dev/images/GizmosDevLogo_32@2x.png

[dart.dev]: https://dart.dev
[flutter.dev]: https://flutter.dev
[cerebral-gardens]: https://www.cerebralgardens.com/
[cerebral-gardens-apps]: https://www.cerebralgardens.com/apps/

[github-davewoodcom]: https://github.com/DaveWoodCom
[mastodon-davewoodx]: https://mastodon.social/@davewoodx
[twitter-davewoodx]: https://twitter.com/davewoodx
[patreon-davewoodx]: https://www.patreon.com/DaveWoodX

[github-gizmosdev]: https://github.com/GizmosDev
[twitter-gizmosdev]: https://twitter.com/gizmosdev

[badge-language]: https://img.shields.io/badge/Dart-%E2%89%A53.14.0-orange.svg?style=flat
[badge-flutter]: https://img.shields.io/badge/Flutter-%E2%89%A53.50.0-02569B.svg?style=flat
[badge-platforms]: https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Linux%20%7C%20macOS%20%7C%20Windows%20%7C%20Web-lightgray.svg?style=flat
[badge-license]: https://img.shields.io/badge/License-BSD%203--Clause-blue.svg?style=flat

[badge-githubsponsors]: https://img.shields.io/badge/GitHub-DaveWoodCom-blue.svg?style=flat
[badge-sponsors]: https://img.shields.io/badge/Sponsors-Cerebral%20Gardens-orange.svg?style=flat
[badge-mastodon]: https://img.shields.io/mastodon/follow/000415670?domain=https%3A%2F%2Fmastodon.social&style=social
[badge-twitter]: https://img.shields.io/twitter/follow/DaveWoodX.svg?style=social
[badge-twitter-gizmosdev]: https://img.shields.io/twitter/follow/GizmosDev.svg?style=social
[badge-patreon]: https://img.shields.io/badge/Patreon-DaveWoodX-F96854.svg?style=flat
