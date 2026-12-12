//
//  gizmos_settings_screen
//
//  Copyright (c) 2021-2026, Dave Wood.
//  All rights reserved.
//  Use of this source code is governed by a BSD-style license that can be found in the LICENSE file.
//

library;

import 'package:material_ui/material_ui.dart';

import '../enums/button_type.dart';
import '../enums/accessory_type.dart';
import '../extensions/material_state.dart';
import '../settings_section.dart';
import '../settings_skin.dart';

/// DefaultSkin
/// Used if no other skin is specified
class DefaultSkin extends SettingsSkinDelegate {
  // Constructor
  DefaultSkin() : super();

  // Customization Methods
  // - Colours
  // These all come from [colorScheme], which is your app's `Theme.of(context).colorScheme` unless you override it, so the
  // settings screen follows your app's `ThemeData` (light or dark) without you setting colours twice. Everything tinted
  // with the primary colour goes through [primaryColor], so overriding that one method recolours all of them.

  /// The opacity Material uses for disabled content.
  static const double disabledOpacity = 0.38;

  /// The colour scheme the colours below are taken from. Defaults to the app's theme. Override it to give the settings
  /// screen a different scheme from the rest of your app.
  ColorScheme colorScheme(BuildContext context) {
    return Theme.of(context).colorScheme;
  }

  // - - tints
  @override
  Color primaryColor(BuildContext context, {Set<WidgetState>? widgetStates}) {
    widgetStates ??= <WidgetState>{};
    var primary = colorScheme(context).primary;
    return widgetStates.isDisabled ? primary.withValues(alpha: disabledOpacity) : primary;
  }

  // - - backgrounds
  @override
  Color appHeaderBackgroundColor(BuildContext context) {
    return colorScheme(context).surfaceContainer;
  }

  @override
  Color appBackgroundColor(BuildContext context) {
    return colorScheme(context).surface;
  }

  @override
  Color listBackgroundColor(BuildContext context) {
    return colorScheme(context).surface;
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
    var scheme = colorScheme(context);

    if (widgetStates.isPressed) {
      return Color.alphaBlend(scheme.onSurface.withValues(alpha: 0.12), scheme.surface);
    } else if (widgetStates.isHovering || widgetStates.isFocused) {
      return Color.alphaBlend(primaryColor(context).withValues(alpha: 0.08), scheme.surface);
    } else if (widgetStates.isSelected) {
      return scheme.secondaryContainer;
    } else if (widgetStates.isDisabled) {
      return scheme.surfaceContainerHighest;
    } else {
      // isNormal
      return scheme.surface;
    }
  }

  // - - text colours
  Color appHeaderTextColor(BuildContext context) {
    return colorScheme(context).onSurface;
  }

  Color headerTextColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return primaryColor(context);
  }

  Color footerTextColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).onSurfaceVariant;
  }

  Color titleTextColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    widgetStates ??= <WidgetState>{};
    var scheme = colorScheme(context);

    if (widgetStates.isDisabled) {
      return scheme.onSurface.withValues(alpha: disabledOpacity);
    } else if (widgetStates.isSelected) {
      return scheme.onSecondaryContainer;
    } else {
      return scheme.onSurface;
    }
  }

  Color subtitleTextColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    widgetStates ??= <WidgetState>{};
    var scheme = colorScheme(context);

    if (widgetStates.isDisabled) {
      return scheme.onSurface.withValues(alpha: disabledOpacity);
    } else if (widgetStates.isSelected) {
      return scheme.onSecondaryContainer;
    } else {
      return scheme.onSurfaceVariant;
    }
  }

  Color valueTextColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    widgetStates ??= <WidgetState>{};
    var scheme = colorScheme(context);
    return widgetStates.isDisabled ? scheme.onSurface.withValues(alpha: disabledOpacity) : scheme.onSurfaceVariant;
  }

  /// The text colour of a [ButtonSettingsCell], by its [ButtonType]. The cell fades it when it's disabled.
  Color buttonTextColor(BuildContext context, {ButtonType type = ButtonType.normal, Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    switch (type) {
      case ButtonType.normal:
        return primaryColor(context);
      case ButtonType.destructive:
        return colorScheme(context).error;
      case ButtonType.cancel:
        return colorScheme(context).onSurfaceVariant;
      case ButtonType.custom:
        return titleTextColor(context, extraInfo: extraInfo);
    }
  }

  // - - Switch
  Color? switchActiveColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(colorScheme(context).onPrimary, widgetStates);
  }

  Color? switchActiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(primaryColor(context), widgetStates);
  }

  Color? switchInactiveThumbColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(colorScheme(context).outline, widgetStates);
  }

  Color? switchInactiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return _fadeIfDisabled(colorScheme(context).surfaceContainerHighest, widgetStates);
  }

  Color? switchFocusColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return primaryColor(context).withValues(alpha: 0.12);
  }

  Color? switchHoverColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return primaryColor(context).withValues(alpha: 0.08);
  }

  // - - Slider
  Color? sliderActiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return primaryColor(context);
  }

  Color? sliderInactiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).secondaryContainer;
  }

  Color? sliderDisabledActiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).onSurface.withValues(alpha: disabledOpacity);
  }

  Color? sliderDisabledInactiveTrackColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).onSurface.withValues(alpha: 0.12);
  }

  Color? sliderActiveTickMarkColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).onPrimary.withValues(alpha: disabledOpacity);
  }

  Color? sliderInactiveTickMarkColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).onSecondaryContainer.withValues(alpha: disabledOpacity);
  }

  Color? sliderDisabledActiveTickMarkColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).onSurface.withValues(alpha: disabledOpacity);
  }

  Color? sliderDisabledInactiveTickMarkColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).onSurface.withValues(alpha: disabledOpacity);
  }

  Color? sliderThumbColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return primaryColor(context);
  }

  Color? sliderOverlappingShapeStrokeColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return colorScheme(context).surface;
  }

  Color? sliderDisabledThumbColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var scheme = colorScheme(context);
    return Color.alphaBlend(scheme.onSurface.withValues(alpha: disabledOpacity), scheme.surface);
  }

  Color? sliderOverlayColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return primaryColor(context).withValues(alpha: 0.12);
  }

  Color? sliderValueIndicatorColor(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return primaryColor(context);
  }

  // - - misc
  Color keylineColor(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return showKeylines(context) ? colorScheme(context).outlineVariant : Colors.transparent;
  }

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
        return widgetStates.isPressed ? colorScheme(context).onSurface : colorScheme(context).onSurfaceVariant;

      case AccessoryType.custom:
        return primaryColor(context, widgetStates: widgetStates);

      case AccessoryType.none:
        return Colors.transparent;
    }
  }

  Color _fadeIfDisabled(Color color, Set<WidgetState>? widgetStates) {
    return (widgetStates ?? <WidgetState>{}).isDisabled ? color.withValues(alpha: disabledOpacity) : color;
  }

  // Slider
  SliderComponentShape? sliderOverlayShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.overlayShape;
  }

  SliderTickMarkShape? sliderTickMarkShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.tickMarkShape;
  }

  SliderComponentShape? sliderThumbShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.thumbShape;
  }

  SliderTrackShape? sliderTrackShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.trackShape;
  }

  SliderComponentShape? sliderValueIndicatorShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.valueIndicatorShape;
  }

  RangeSliderTickMarkShape? sliderRangeTickMarkShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.rangeTickMarkShape;
  }

  RangeSliderThumbShape? sliderRangeThumbShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.rangeThumbShape;
  }

  RangeSliderTrackShape? sliderRangeTrackShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.rangeTrackShape;
  }

  RangeSliderValueIndicatorShape? sliderRangeValueIndicatorShape(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.rangeValueIndicatorShape;
  }

  ShowValueIndicator? sliderShowValueIndicator(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.showValueIndicator;
  }

  TextStyle? sliderValueIndicatorTextStyle(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.valueIndicatorTextStyle;
  }

  double? sliderMinThumbSeparation(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.minThumbSeparation;
  }

  RangeThumbSelector? sliderThumbSelector(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    var slideThemeData = SliderTheme.of(context);
    return slideThemeData.thumbSelector;
  }

  // Text Styles
  // - app header
  @override
  TextStyle appHeaderTextStyle(BuildContext context) {
    return TextStyle(color: appHeaderTextColor(context), fontFamily: 'sans-serif', fontSize: 20, fontWeight: FontWeight.w500);
  }

  // - header
  @override
  TextStyle headerTextStyle(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: headerTextColor(context, extraInfo: extraInfo),
      fontFamily: 'sans-serif',
      fontSize: 24,
      fontWeight: FontWeight.w400,
    );
  }

  // - footer
  @override
  TextStyle footerTextStyle(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: footerTextColor(context, extraInfo: extraInfo),
      fontFamily: 'sans-serif',
      fontSize: 13,
      fontWeight: FontWeight.w400,
    );
  }

  // - title
  @override
  TextStyle titleTextStyle(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: titleTextColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
      fontFamily: 'sans-serif',
      fontSize: 18,
      fontWeight: FontWeight.w400,
    );
  }

  @override
  TextStyle subtitleTextStyle(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: subtitleTextColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
      fontFamily: 'sans-serif',
      fontSize: 16,
      fontWeight: FontWeight.w400,
    );
  }

  // - value
  @override
  TextStyle valueTextStyle(BuildContext context, {Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo}) {
    return TextStyle(
      color: valueTextColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
      fontFamily: 'sans-serif',
      fontSize: 16,
      fontWeight: FontWeight.w300,
    );
  }

  // Dimensions
  double leadingIndent(BuildContext context) {
    return 40.0;
  }

  double headerHeight(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 56.0;
  }

  double footerHeight(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 20.0;
  }

  double rowHeight(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 80.0;
  }

  double sliderTrackHeight(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 1.0;
  }

  double keylineThickness(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return 1.0;
  }

  // Options
  bool showKeylines(BuildContext context) {
    return true;
  }

  @override
  ScrollPhysics defaultScrollPhysics(BuildContext context) {
    return BouncingScrollPhysics();
  }

  // Misc Widget Helpers
  Widget leadingCellPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 20, height: 20);
  }

  Widget trailingCellPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 20, height: 20);
  }

  Widget horizontalPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 4, height: 1);
  }

  Widget verticalPadding(BuildContext context, {Map<String, dynamic>? extraInfo}) {
    return SizedBox(width: 1, height: 4);
  }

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

  Widget wrappedLeadingWidget(BuildContext context, {Key? key, Set<WidgetState>? widgetStates, Map<String, dynamic>? extraInfo, Widget? child}) {
    child ??= SizedBox(width: leadingIndent(context), height: leadingIndent(context));
    return Center(
      key: key,
      child: Container(color: Colors.transparent, width: leadingIndent(context), height: leadingIndent(context), alignment: Alignment.center, child: child),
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
                wrappedLeadingWidget(context, child: SizedBox.shrink()),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.bottomStart,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(header, style: headerTextStyle(context), overflow: TextOverflow.ellipsis),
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
    return SizedBox.shrink(key: key);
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
    return (cellIndex < (cellCount - 1)) ? SizedBox.shrink(key: key) : keyline(context, key: key, extraInfo: extraInfo);
  }

  /// Setting Cell
  /// This generates the frame of a settings cell, with the contents supplied by the [child] parameter
  /// - [context] the current BuildContext
  /// - [widgetStates] a set of the current states this cell is in (pressed, selected, disabled, etc)
  /// - [accessoryType] can indicate if a disclosure arrow, checkmark, or other symbol should be on the trailing side of cell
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
                  if (title.isNotEmpty && subtitle.isNotEmpty) verticalPadding(context, extraInfo: extraInfo),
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
              child: Switch(
                activeThumbColor: switchActiveColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                inactiveThumbColor: switchInactiveThumbColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                activeTrackColor: switchActiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                inactiveTrackColor: switchInactiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                focusColor: switchFocusColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                hoverColor: switchHoverColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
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
                  Text(
                    title,
                    style: titleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle.isNotEmpty) verticalPadding(context, extraInfo: extraInfo),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style: subtitleTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overflow: TextOverflow.ellipsis,
                    ),
                  verticalPadding(context, extraInfo: extraInfo),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: sliderTrackHeight(context, extraInfo: extraInfo),
                      activeTrackColor: sliderActiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      inactiveTrackColor: sliderInactiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      disabledActiveTrackColor: sliderDisabledActiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      disabledInactiveTrackColor: sliderDisabledInactiveTrackColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      activeTickMarkColor: sliderActiveTickMarkColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      inactiveTickMarkColor: sliderInactiveTickMarkColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      disabledActiveTickMarkColor: sliderDisabledActiveTickMarkColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      disabledInactiveTickMarkColor: sliderDisabledInactiveTickMarkColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      thumbColor: sliderThumbColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overlappingShapeStrokeColor: sliderOverlappingShapeStrokeColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      disabledThumbColor: sliderDisabledThumbColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overlayColor: sliderOverlayColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      valueIndicatorColor: sliderValueIndicatorColor(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      overlayShape: sliderOverlayShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      tickMarkShape: sliderTickMarkShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      thumbShape: sliderThumbShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      trackShape: sliderTrackShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      valueIndicatorShape: sliderValueIndicatorShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      rangeTickMarkShape: sliderRangeTickMarkShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      rangeThumbShape: sliderRangeThumbShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      rangeTrackShape: sliderRangeTrackShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      rangeValueIndicatorShape: sliderRangeValueIndicatorShape(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      showValueIndicator: sliderShowValueIndicator(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      valueIndicatorTextStyle: sliderValueIndicatorTextStyle(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      minThumbSeparation: sliderMinThumbSeparation(context, widgetStates: widgetStates, extraInfo: extraInfo),
                      thumbSelector: sliderThumbSelector(context, widgetStates: widgetStates, extraInfo: extraInfo),
                    ),
                    child: Slider(value: value, onChanged: widgetStates.isDisabled ? null : onChanged),
                  ),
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
