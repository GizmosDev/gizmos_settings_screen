//
//  gizmos_settings_screen
//
//  Copyright (c) 2021-2026, Dave Wood.
//  All rights reserved.
//  Use of this source code is governed by a BSD-style license that can be found in the LICENSE file.
//

library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../enums/button_type.dart';
import '../enums/accessory_type.dart';
import '../extensions/material_state.dart';
import '../settings_section.dart';
import '../skins/default.dart';

/// CupertinoSettingsSkin
/// Modeled to closely resemble a plain settings screen on iOS
class CupertinoSettingsSkin extends DefaultSkin {
  // Constructor
  CupertinoSettingsSkin() : super();

  // Customization Methods
  // - Colours
  // These are the iOS system colours (the ones iOS's own Settings app uses), in their light or dark variant to match
  // [brightness], which follows your app's theme. The tint comes from your theme too: a `CupertinoTheme`'s
  // `primaryColor`, or in a `MaterialApp`, your `ThemeData`'s `cupertinoOverrideTheme` or else its `colorScheme.primary`.

  /// Whether to use the light or dark variants of the iOS system colours. Defaults to the app's theme brightness.
  Brightness brightness(BuildContext context) {
    return CupertinoTheme.brightnessOf(context);
  }

  /// Picks the variant of [color] that matches [brightness] (and the platform's high-contrast setting). Colours that
  /// aren't [CupertinoDynamicColor]s are returned unchanged.
  Color resolveColor(BuildContext context, Color color) {
    if (color is! CupertinoDynamicColor) return color;
    var highContrast = MediaQuery.maybeHighContrastOf(context) ?? false;
    if (brightness(context) == Brightness.dark) {
      return highContrast ? color.darkHighContrastColor : color.darkColor;
    }
    return highContrast ? color.highContrastColor : color.color;
  }

  // An opaque version of iOS's navigation bar background.
  static const CupertinoDynamicColor _navigationBarBackground = CupertinoDynamicColor.withBrightness(
    color: Color(0xFFF9F9F9),
    darkColor: Color(0xFF1D1D1D),
  );

  // - - tints
  @override
  Color primaryColor(BuildContext context, {Set<WidgetState>? widgetStates}) {
    widgetStates ??= <WidgetState>{};
    var primary = resolveColor(context, CupertinoTheme.of(context).primaryColor);
    return widgetStates.isDisabled ? primary.withValues(alpha: DefaultSkin.disabledOpacity) : primary;
  }

  // - - backgrounds
  @override
  Color appHeaderBackgroundColor(BuildContext context) {
    return resolveColor(context, _navigationBarBackground);
  }

  @override
  Color appBackgroundColor(BuildContext context) {
    return resolveColor(context, CupertinoColors.systemGroupedBackground);
  }

  @override
  Color listBackgroundColor(BuildContext context) {
    return resolveColor(context, CupertinoColors.systemGroupedBackground);
  }

  @override
  Color headerBackgroundColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return listBackgroundColor(context);
  }

  @override
  Color footerBackgroundColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return headerBackgroundColor(context);
  }

  @override
  Color cellBackgroundColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    widgetStates ??= <WidgetState>{};

    if (widgetStates.isPressed) {
      return resolveColor(context, CupertinoColors.systemGrey4);
    } else if (widgetStates.isHovering || widgetStates.isFocused) {
      return primaryColor(context).withValues(alpha: 0.2);
    } else if (widgetStates.isSelected) {
      return primaryColor(context).withValues(alpha: 0.4);
    } else if (widgetStates.isDisabled) {
      return resolveColor(context, CupertinoColors.tertiarySystemGroupedBackground);
    } else {
      // isNormal
      return resolveColor(context, CupertinoColors.secondarySystemGroupedBackground);
    }
  }

  // - - text colours
  @override
  Color appHeaderTextColor(BuildContext context) {
    return resolveColor(context, CupertinoColors.label);
  }

  @override
  Color headerTextColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return resolveColor(context, CupertinoColors.secondaryLabel);
  }

  @override
  Color footerTextColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return headerTextColor(context);
  }

  @override
  Color titleTextColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    widgetStates ??= <WidgetState>{};
    return resolveColor(context, widgetStates.isDisabled ? CupertinoColors.tertiaryLabel : CupertinoColors.label);
  }

  @override
  Color subtitleTextColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    widgetStates ??= <WidgetState>{};
    return resolveColor(context, widgetStates.isDisabled ? CupertinoColors.tertiaryLabel : CupertinoColors.secondaryLabel);
  }

  @override
  Color valueTextColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    widgetStates ??= <WidgetState>{};
    return resolveColor(context, widgetStates.isDisabled ? CupertinoColors.tertiaryLabel : CupertinoColors.secondaryLabel);
  }

  @override
  Color buttonTextColor(BuildContext context, {ButtonType type = ButtonType.normal, Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    switch (type) {
      case ButtonType.normal:
        return primaryColor(context);
      case ButtonType.destructive:
        return resolveColor(context, CupertinoColors.systemRed);
      case ButtonType.cancel:
        return resolveColor(context, CupertinoColors.secondaryLabel);
      case ButtonType.custom:
        return titleTextColor(context, extraInfo: extraInfo);
    }
  }

  // - - Switch
  @override
  Color? switchActiveColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(CupertinoColors.white, widgetStates);
  }

  @override
  Color? switchActiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(resolveColor(context, CupertinoColors.systemGreen), widgetStates);
  }

  @override
  Color? switchInactiveThumbColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(CupertinoColors.white, widgetStates);
  }

  @override
  Color? switchInactiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(resolveColor(context, CupertinoColors.secondarySystemFill), widgetStates);
  }

  // - - Slider
  Color? sliderActiveColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return primaryColor(context, widgetStates: widgetStates);
  }

  @override
  Color? sliderThumbColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return CupertinoColors.white;
  }

  // - - misc
  @override
  Color keylineColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return showKeylines(context) ? resolveColor(context, CupertinoColors.separator) : Colors.transparent;
  }

  @override
  Color accessoryColor(
    BuildContext context, {
    AccessoryType accessoryType = AccessoryType.none,
    Set<WidgetState>? widgetStates,
    Map<String, dynamic>? extraInfo,
  }) {
    widgetStates ??= <WidgetState>{};

    switch (accessoryType) {
      case AccessoryType.check:
        return primaryColor(context, widgetStates: widgetStates);

      case AccessoryType.disclosure:
        return resolveColor(context, widgetStates.isPressed ? CupertinoColors.secondaryLabel : CupertinoColors.tertiaryLabel);

      case AccessoryType.custom:
        return primaryColor(context, widgetStates: widgetStates);

      case AccessoryType.none:
        return Colors.transparent;
    }
  }

  Color _fadeIfDisabled(Color color, Set<WidgetState>? widgetStates) {
    return (widgetStates ?? <WidgetState>{}).isDisabled ? color.withValues(alpha: DefaultSkin.disabledOpacity) : color;
  }

  // Text Styles
  // - app header
  @override
  TextStyle appHeaderTextStyle(BuildContext context) {
    return TextStyle(color: appHeaderTextColor(context), fontFamily: 'Helvetica Neue', fontSize: 18, fontWeight: FontWeight.w700);
  }

  // - header
  @override
  TextStyle headerTextStyle(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: headerTextColor(context, extraInfo: extraInfo),
      fontFamily: 'Helvetica Neue',
      fontSize: 13,
      fontWeight: FontWeight.w400,
    );
  }

  // - footer
  @override
  TextStyle footerTextStyle(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: footerTextColor(context, extraInfo: extraInfo),
      fontFamily: 'Helvetica Neue',
      fontSize: 13,
      fontWeight: FontWeight.w400,
    );
  }

  // - title
  @override
  TextStyle titleTextStyle(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: titleTextColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
      fontFamily: 'Helvetica Neue',
      fontSize: 17,
      fontWeight: FontWeight.w400,
    );
  }

  @override
  TextStyle subtitleTextStyle(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: subtitleTextColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
      fontFamily: 'Helvetica Neue',
      fontSize: 12,
      fontWeight: FontWeight.w300,
    );
  }

  // - value
  @override
  TextStyle valueTextStyle(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: valueTextColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
      fontFamily: 'Helvetica Neue',
      fontSize: 16,
      fontWeight: FontWeight.w400,
    );
  }

  // Dimensions
  @override
  double headerHeight(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 56.0;
  }

  @override
  double footerHeight(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 20.0;
  }

  @override
  double rowHeight(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 44.0;
  }

  @override
  double keylineThickness(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 1.0;
  }

  // Options
  @override
  bool showKeylines(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return true;
  }

  @override
  ScrollPhysics defaultScrollPhysics(BuildContext context) {
    return BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }

  // Misc Widget Helpers
  @override
  Widget leadingCellPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 20, height: 20);
  }

  @override
  Widget trailingCellPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 20, height: 20);
  }

  @override
  Widget horizontalPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 4, height: 1);
  }

  @override
  Widget verticalPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 1, height: 4);
  }

  @override
  Widget keyline(BuildContext context, {Key? key, double indent = 0.0, Map<String, dynamic>? extraInfo}) {
    if (!showKeylines(context)) return SizedBox.shrink();

    // Padding + an unsized Container fills the width this keyline is actually given, not the whole screen, so it can't
    // overflow a narrower parent (e.g. a horizontal safe-area inset) or go negative when the first frame reports a width
    // of 0. It also supports intrinsic sizing, which SettingsSection needs (it wraps its cells in an IntrinsicHeight).
    return Padding(
      key: key,
      padding: EdgeInsetsDirectional.only(start: indent),
      child: Container(
        height: keylineThickness(context, extraInfo: extraInfo),
        color: keylineColor(context, extraInfo: extraInfo),
      ),
    );
  }

  @override
  Widget? accessoryWidget(
    BuildContext context, {
    AccessoryType accessoryType = AccessoryType.none,
    Set<WidgetState>? widgetStates,
    Map<String, dynamic>? extraInfo,
  }) {
    Widget? accessoryWidget;

    switch (accessoryType) {
      case AccessoryType.check:
        accessoryWidget = Icon(
          Icons.check,
          color: accessoryColor(context, accessoryType: accessoryType, widgetStates: widgetStates, extraInfo: extraInfo),
        );
        break;

      case AccessoryType.disclosure:
        accessoryWidget = Icon(
          Icons.arrow_forward_ios_rounded,
          color: accessoryColor(context, accessoryType: accessoryType, widgetStates: widgetStates, extraInfo: extraInfo),
          size: 14.0,
        );
        break;

      case AccessoryType.custom:
        if (extraInfo != null) {
          var customAccessoryWidget = extraInfo['CustomAccessory'] as Widget?;
          if (customAccessoryWidget != null) {
            accessoryWidget = customAccessoryWidget;
          }
        }
        break;

      case AccessoryType.none:
        break;
    }

    return accessoryWidget;
  }

  @override
  Widget wrappedLeadingWidget(BuildContext context, {Key? key, Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo, Widget? child}) {
    child ??= SizedBox.shrink();
    return Center(
      key: key,
      child: Container(color: Colors.transparent, alignment: Alignment.center, child: child),
    );
  }

  // Widget Generators
  /// Section Header
  @override
  Widget sectionHeader(BuildContext context, {Key? key, String? header, Map<String, dynamic>? extraInfo}) {
    return Container(
      key: key,
      height: headerHeight(context),
      color: headerBackgroundColor(context),
      child: header == null || header.isEmpty
          ? SizedBox.shrink()
          : Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                leadingCellPadding(context, extraInfo: extraInfo),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.bottomStart,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(header.toUpperCase(), style: headerTextStyle(context), overflow: TextOverflow.ellipsis),
                        SizedBox(width: 1, height: 8),
                      ],
                    ),
                  ),
                ),
                trailingCellPadding(context, extraInfo: extraInfo),
              ],
            ),
    );
  }

  /// Section Footer
  @override
  Widget sectionFooter(BuildContext context, {Key? key, String? footer, Map<String, dynamic>? extraInfo}) {
    if (footer?.isEmpty ?? true) return SizedBox.shrink();

    return Container(
      key: key,
      height: footerHeight(context),
      color: footerBackgroundColor(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leadingCellPadding(context, extraInfo: extraInfo),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: Text(footer ?? '', style: footerTextStyle(context), overflow: TextOverflow.ellipsis),
            ),
          ),
          trailingCellPadding(context, extraInfo: extraInfo),
        ],
      ),
    );
  }

  /// Section
  @override
  Widget section(BuildContext context, SettingsSection section) {
    return section;
  }

  /// Cells

  /// Settings Cell Topper
  /// - a widget to appear above of the settings cell (keyline or something)
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [cellIndex] the index number of this cell in its section
  /// - [cellCount] the total number of cells in its section
  /// - [extraInfo] a map where you can pass additional info through to your subclasses to be used however you need
  @override
  Widget settingsCellTop(
    BuildContext context, {
    Key? key,
    Set<WidgetState>? widgetStates,
    required int cellIndex,
    required int cellCount,
    Map<String, dynamic>? extraInfo,
  }) {
    return cellIndex == 0 ? keyline(context, key: key, extraInfo: extraInfo) : SizedBox.shrink();
  }

  /// Settings Cell Bottom
  /// - a widget to appear below of the settings cell (keyline or something)
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [cellIndex] the index number of this cell in its section
  /// - [cellCount] the total number of cells in its section
  /// - [extraInfo] a map where you can pass additional info through to your subclasses to be used however you need
  @override
  Widget settingsCellBottom(
    BuildContext context, {
    Key? key,
    Set<WidgetState>? widgetStates,
    required int cellIndex,
    required int cellCount,
    Map<String, dynamic>? extraInfo,
  }) {
    return keyline(context, key: key, indent: cellIndex < (cellCount - 1) ? 20 : 0, extraInfo: extraInfo);
  }

  /// Setting Cell
  /// This generates the frame of a settings cell, with the contents supplied by the [child] parameter
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [extraInfo] a map where you can pass additional info through to your subclasses to be used however you need
  /// - [child] the rendered contents of the cell, possibly generated via one of the ...Content() methods below
  @override
  Widget settingsCell(BuildContext context, {Key? key, Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo, required Widget child}) {
    return Container(
      key: key,
      color: cellBackgroundColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
      // height: rowHeight(context, extraInfo: extraInfo),
      child: child,
    );
  }

  /// Details Content
  /// This generates the internal contents of a standard details cell with an optional icon/image, title, subtitle, value and accessory
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [title] main text description
  /// - [subtitle] secondary text description
  /// - [value] current value for this setting/cell
  /// - [leadingWidget] an optional leading image/icon
  /// - [accessoryType] can indicate if a disclosure arrow, checkmark, or other symbol should be on the trailing side of cell
  /// - [extraInfo] a map where you can pass additional info through to your subclasses to be used however you need
  @override
  Widget detailsContent(
    BuildContext context, {
    Key? key,
    Set<WidgetState>? widgetStates,
    String title = '',
    String subtitle = '',
    String value = '',
    Widget? leadingWidget,
    AccessoryType accessoryType = AccessoryType.none,
    Map<String, dynamic>? extraInfo,
  }) {
    var accessoryWidget = this.accessoryWidget(context, accessoryType: accessoryType, widgetStates: widgetStates, extraInfo: extraInfo);

    return Container(
      key: key,
      color: Colors.transparent,
      height: rowHeight(context, extraInfo: extraInfo),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leadingCellPadding(context, extraInfo: extraInfo),
          if (leadingWidget != null) wrappedLeadingWidget(context, extraInfo: extraInfo, child: leadingWidget),
          if (leadingWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          Flexible(
            flex: 1,
            fit: FlexFit.tight,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty)
                    Text(
                      title,
                      style: titleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style: subtitleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ),
          if (value.isNotEmpty) horizontalPadding(context, extraInfo: extraInfo),
          if (value.isNotEmpty)
            Flexible(
              flex: 0,
              fit: FlexFit.loose,
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  value,
                  style: valueTextStyle(context, extraInfo: extraInfo),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          if (accessoryWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          ?accessoryWidget,
          trailingCellPadding(context, extraInfo: extraInfo),
        ],
      ),
    );
  }

  /// Switch Content
  /// This generates the internal contents of a toggle/switch cell with an optional icon/image, title, subtitle, value (used to set the initial value of the switch) and accessory
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [title] main text description
  /// - [subtitle] secondary text description
  /// - [value] current value for this setting/cell
  /// - [leadingWidget] an optional leading image/icon
  /// - [accessoryType] can indicate if a disclosure arrow, checkmark, or other symbol should be on the trailing side of cell
  /// - [onChanged] callback method called when the value of the swich changes
  /// - [extraInfo] a map where you can pass additional info through to your subclasses to be used however you need
  @override
  Widget switchContent(
    BuildContext context, {
    Key? key,
    Set<WidgetState>? widgetStates,
    String title = '',
    String subtitle = '',
    bool value = false,
    Widget? leadingWidget,
    AccessoryType accessoryType = AccessoryType.none,
    required Function(bool) onChanged,
    Map<String, dynamic>? extraInfo,
  }) {
    var accessoryWidget = this.accessoryWidget(context, accessoryType: accessoryType, widgetStates: widgetStates, extraInfo: extraInfo);

    return Container(
      key: key,
      color: Colors.transparent,
      height: rowHeight(context, extraInfo: extraInfo),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leadingCellPadding(context, extraInfo: extraInfo),
          if (leadingWidget != null) wrappedLeadingWidget(context, extraInfo: extraInfo, child: leadingWidget),
          if (leadingWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty)
                    Text(
                      title,
                      style: titleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style: subtitleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ),
          horizontalPadding(context, extraInfo: extraInfo),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: CupertinoSwitch(
                thumbColor: switchActiveColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                activeTrackColor: switchActiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                inactiveThumbColor: switchInactiveThumbColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                inactiveTrackColor: switchInactiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                value: value,
                onChanged: onChanged,
              ),
            ),
          ),
          if (accessoryWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          ?accessoryWidget,
          trailingCellPadding(context, extraInfo: extraInfo),
        ],
      ),
    );
  }

  /// Slider Content
  /// This generates the internal contents of a slider cell with an optional icon/image, title, subtitle, value (used to set the initial value of the slider) and accessory
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [title] main text description
  /// - [subtitle] secondary text description
  /// - [value] current value for this setting/cell
  /// - [leadingWidget] an optional leading image/icon
  /// - [accessoryType] can indicate if a disclosure arrow, checkmark, or other symbol should be on the trailing side of cell
  /// - [onChanged] callback method called when the value of the slider changes
  /// - [extraInfo] a map where you can pass additional info through to your subclasses to be used however you need
  @override
  Widget sliderContent(
    BuildContext context, {
    Key? key,
    Set<WidgetState>? widgetStates,
    String title = '',
    String subtitle = '',
    double value = 0.0,
    Widget? leadingWidget,
    AccessoryType accessoryType = AccessoryType.none,
    required Function(double) onChanged,
    Map<String, dynamic>? extraInfo,
  }) {
    widgetStates ??= <WidgetState>{};
    var accessoryWidget = this.accessoryWidget(context, accessoryType: accessoryType, widgetStates: widgetStates, extraInfo: extraInfo);

    return Container(
      key: key,
      color: Colors.transparent,
      height: rowHeight(context, extraInfo: extraInfo),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leadingCellPadding(context, extraInfo: extraInfo),
          if (leadingWidget != null) wrappedLeadingWidget(context, extraInfo: extraInfo, child: leadingWidget),
          if (leadingWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty)
                    Text(
                      title,
                      style: titleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style: subtitleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ),
          horizontalPadding(context, extraInfo: extraInfo),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: CupertinoSlider(
                activeColor: sliderActiveColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                thumbColor: sliderThumbColor(context, widgetStates: widgetStates, extraInfo: extraInfo) ?? CupertinoColors.white,
                onChanged: widgetStates.isDisabled ? null : onChanged,
                value: value,
              ),
            ),
          ),
          if (accessoryWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          ?accessoryWidget,
          trailingCellPadding(context, extraInfo: extraInfo),
        ],
      ),
    );
  }

  /// Button Content
  /// This generates the internal contents of a button cell with an optional icon/image, title, subtitle, and accessory
  /// Note: the callback to handle the button press is handled in the main settings cell, so it isn't passed down to this content method
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [type] a button type (Normal, Cancel, Destructive, or Custom)
  /// - [title] main text description
  /// - [subtitle] secondary text description
  /// - [leadingWidget] an optional leading image/icon
  /// - [accessoryType] can indicate if a disclosure arrow, checkmark, or other symbol should be on the trailing side of cell
  /// - [extraInfo] a map where you can pass additional info through to your subclasses to be used however you need
  @override
  Widget buttonContent(
    BuildContext context, {
    Key? key,
    Set<WidgetState>? widgetStates,
    ButtonType type = ButtonType.normal,
    String title = '',
    String subtitle = '',
    Widget? leadingWidget,
    AccessoryType accessoryType = AccessoryType.none,
    Map<String, dynamic>? extraInfo,
  }) {
    widgetStates ??= <WidgetState>{};
    var accessoryWidget = this.accessoryWidget(context, accessoryType: accessoryType, widgetStates: widgetStates, extraInfo: extraInfo);

    var titleTextStyle = this.titleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo);
    var subtitleTextStyle = this.subtitleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo);
    var textColor = buttonTextColor(context, type: type, widgetStates: widgetStates, extraInfo: extraInfo);

    if (widgetStates.isDisabled) {
      titleTextStyle = titleTextStyle.copyWith(color: textColor.withValues(alpha: DefaultSkin.disabledOpacity));
    } else {
      titleTextStyle = titleTextStyle.copyWith(color: textColor);
    }

    return Container(
      key: key,
      color: Colors.transparent,
      height: rowHeight(context, extraInfo: extraInfo),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leadingCellPadding(context, extraInfo: extraInfo),
          if (leadingWidget != null) wrappedLeadingWidget(context, extraInfo: extraInfo, child: leadingWidget),
          if (leadingWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty) Text(title, style: titleTextStyle, overflow: TextOverflow.ellipsis),
                  if (subtitle.isNotEmpty) Text(subtitle, style: subtitleTextStyle, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ),
          if (accessoryWidget != null) horizontalPadding(context, extraInfo: extraInfo),
          ?accessoryWidget,
          trailingCellPadding(context, extraInfo: extraInfo),
        ],
      ),
    );
  }
}
