//
//  gizmos_settings_screen
//
//  Copyright (c) 2021-2026, Dave Wood.
//  All rights reserved.
//  Use of this source code is governed by a BSD-style license that can be found in the LICENSE file.
//

library;

import 'package:material_ui/material_ui.dart';

import '../skins/material.dart';

/// MaterialDarkSettingsSkin
/// Modeled to closely resemble a plain settings screen on Android with Dark Mode enabled.
///
/// [MaterialSettingsSkin] already follows your app's theme, light or dark, so you only need this skin to show a dark
/// settings screen inside an app whose theme is light. It uses your theme's colour scheme when that's already dark, and
/// otherwise a dark scheme generated from your theme's primary colour.
class MaterialDarkSettingsSkin extends MaterialSettingsSkin {
  // Constructor
  MaterialDarkSettingsSkin() : super();

  // Generating a scheme is relatively slow, and the skin asks for its colours often, so keep the ones we've made.
  static final Map<Color, ColorScheme> _darkSchemes = <Color, ColorScheme>{};

  @override
  ColorScheme colorScheme(BuildContext context) {
    var scheme = super.colorScheme(context);
    if (scheme.brightness == Brightness.dark) return scheme;
    return _darkSchemes.putIfAbsent(scheme.primary, () => ColorScheme.fromSeed(seedColor: scheme.primary, brightness: Brightness.dark));
  }
}
