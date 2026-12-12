//
//  gizmos_settings_screen_example
//
//  Copyright (c) 2021-2026, Dave Wood.
//  All rights reserved.
//  Use of this source code is governed by a BSD-style license that can be found in the LICENSE file.
//

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gizmos_settings_screen/gizmos_settings_screen.dart';

import 'dog_type.dart';
import 'main_view.dart';

// Start in the Cupertino look on Apple platforms and Material elsewhere; the in-app button switches between them.
// defaultTargetPlatform, unlike dart:io's Platform, also works on the web.
bool useMaterial = switch (defaultTargetPlatform) {
  TargetPlatform.iOS || TargetPlatform.macOS => false,
  _ => true,
};

// Note: useDarkMode could be enhanced to query the system setting
bool useDarkMode = false;

// The app's theme mode. The skins follow the app's theme, so switching between light and dark is just a theme change.
final ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);

bool defaultSampleBooleanSetting = false;
double defaultDoubleSetting = 0.5;
double defaultDoubleSetting2 = 0.5;
DogType defaultSampleDogType = DogType.cavalierKingCharlesSpaniel;

late SharedPreferences prefs;
late DefaultSkin skinDelegate;

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  static void updateSkin() {
    // One skin covers both light and dark: it takes its colours from the theme below.
    skinDelegate = useMaterial ? MaterialSettingsSkin() : CupertinoSettingsSkin();
    themeMode.value = useDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  // The skins take their colours from these themes: the Material skin from `colorScheme`, and the Cupertino skin uses
  // the iOS system colours with `cupertinoOverrideTheme`'s primary colour as its tint.
  static ThemeData theme(Brightness brightness) {
    return ThemeData(
      // `fidelity` keeps the generated primary colour close to the seed, so it's the blue we asked for.
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: brightness, dynamicSchemeVariant: DynamicSchemeVariant.fidelity),
      cupertinoOverrideTheme: const CupertinoThemeData(primaryColor: CupertinoColors.systemBlue),
    );
  }

  // Build
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) {
        return MaterialApp(
          title: 'Gizmos.Dev Settings Screen Example',
          theme: theme(Brightness.light),
          darkTheme: theme(Brightness.dark),
          themeMode: mode,
          home: MainView(title: 'Gizmos.Dev Settings Screen Example'),
        );
      },
    );
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  prefs = await SharedPreferences.getInstance();
  ExampleApp.updateSkin();

  // Check if we've saved a dog type yet, if not assign the default
  // Note: this is only needed because the way I've set up the DogType enum,
  // it will default to DogType.Other which isn't as good as our desired default
  var savedDogTypeId = prefs.getString('sampleDogType') ?? '';
  if (savedDogTypeId.isEmpty) {
    await prefs.setString('sampleDogType', defaultSampleDogType.id);
  }

  runApp(ExampleApp());
}
