//
//  gizmos_settings_screen
//
//  Copyright (c) 2021-2026, Dave Wood.
//  All rights reserved.
//  Use of this source code is governed by a BSD-style license that can be found in the LICENSE file.
//

library;

import 'package:material_ui/material_ui.dart';

import '../skins/cupertino.dart';

/// CupertinoDarkSettingsSkin
/// Modeled to closely resemble a plain settings screen on iOS with Dark Mode enabled.
///
/// [CupertinoSettingsSkin] already follows your app's brightness, light or dark, so you only need this skin to show a
/// dark settings screen inside an app that is in light mode. It always uses the dark variants of the iOS system colours.
class CupertinoDarkSettingsSkin extends CupertinoSettingsSkin {
  // Constructor
  CupertinoDarkSettingsSkin() : super();

  @override
  Brightness brightness(BuildContext context) {
    return Brightness.dark;
  }
}
