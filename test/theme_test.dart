import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:gizmos_settings_screen/gizmos_settings_screen.dart';

/// The skins take their colours from the app's theme, so an app only sets its colours once, in its `ThemeData`.
void main() {
  final light = ColorScheme.fromSeed(seedColor: Colors.green);
  final dark = ColorScheme.fromSeed(seedColor: Colors.green, brightness: Brightness.dark);

  /// Pumps an app with [scheme] and returns a context below its theme.
  Future<BuildContext> pumpTheme(WidgetTester tester, ColorScheme scheme, {CupertinoThemeData? cupertino}) async {
    late BuildContext captured;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(colorScheme: scheme, cupertinoOverrideTheme: cupertino),
        home: Builder(
          builder: (context) {
            captured = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    return captured;
  }

  Color resolve(BuildContext context, CupertinoDynamicColor color, Brightness brightness) => brightness == Brightness.dark ? color.darkColor : color.color;

  group('Material skins follow the ColorScheme', () {
    for (final entry in <String, DefaultSkin Function()>{'DefaultSkin': DefaultSkin.new, 'MaterialSettingsSkin': MaterialSettingsSkin.new}.entries) {
      for (final scheme in [light, dark]) {
        testWidgets('${entry.key} in ${scheme.brightness.name}', (tester) async {
          final context = await pumpTheme(tester, scheme);
          final skin = entry.value();

          expect(skin.primaryColor(context), scheme.primary);
          expect(skin.appHeaderBackgroundColor(context), scheme.surfaceContainer);
          expect(skin.appHeaderTextColor(context), scheme.onSurface);
          expect(skin.listBackgroundColor(context), scheme.surface);
          expect(skin.cellBackgroundColor(context), scheme.surface);
          expect(skin.titleTextColor(context), scheme.onSurface);
          expect(skin.subtitleTextColor(context), scheme.onSurfaceVariant);
          expect(skin.keylineColor(context), scheme.outlineVariant);
          expect(skin.accessoryColor(context, accessoryType: AccessoryType.check), scheme.primary);
          expect(skin.buttonTextColor(context, type: ButtonType.normal), scheme.primary);
          expect(skin.buttonTextColor(context, type: ButtonType.destructive), scheme.error);
        });
      }
    }

    testWidgets('disabled colours are faded', (tester) async {
      final context = await pumpTheme(tester, light);
      final skin = MaterialSettingsSkin();
      expect(skin.primaryColor(context, widgetStates: {WidgetState.disabled}), light.primary.withValues(alpha: 0.38));
      expect(skin.titleTextColor(context, widgetStates: {WidgetState.disabled}), light.onSurface.withValues(alpha: 0.38));
    });

    testWidgets('MaterialDarkSettingsSkin uses dark colours even in a light theme', (tester) async {
      final context = await pumpTheme(tester, light);
      final scheme = MaterialDarkSettingsSkin().colorScheme(context);
      expect(scheme.brightness, Brightness.dark);
      expect(MaterialDarkSettingsSkin().listBackgroundColor(context), scheme.surface);
      expect(MaterialDarkSettingsSkin().listBackgroundColor(context), isNot(light.surface));
    });

    testWidgets('MaterialDarkSettingsSkin uses the theme as-is when it is already dark', (tester) async {
      final context = await pumpTheme(tester, dark);
      expect(MaterialDarkSettingsSkin().colorScheme(context), dark);
    });
  });

  group('a subclass that overrides primaryColor keeps its colour everywhere the tint is used', () {
    const brand = _brand;
    for (final entry in <String, DefaultSkin Function()>{
      'DefaultSkin': _BrandDefaultSkin.new,
      'MaterialSettingsSkin': _BrandMaterialSkin.new,
      'CupertinoSettingsSkin': _BrandCupertinoSkin.new,
    }.entries) {
      testWidgets(entry.key, (tester) async {
        final context = await pumpTheme(tester, light);
        final skin = entry.value();
        expect(skin.buttonTextColor(context, type: ButtonType.normal), brand);
        expect(skin.accessoryColor(context, accessoryType: AccessoryType.check), brand);
        if (skin is! CupertinoSettingsSkin) {
          expect(skin.headerTextColor(context), brand);
          expect(skin.switchActiveTrackColor(context), brand);
          expect(skin.sliderActiveTrackColor(context), brand);
          expect(skin.sliderThumbColor(context), brand);
        } else {
          expect(skin.sliderActiveColor(context), brand);
        }
      });
    }
  });

  group('Cupertino skins follow the theme brightness and primary colour', () {
    for (final scheme in [light, dark]) {
      testWidgets('CupertinoSettingsSkin in ${scheme.brightness.name}', (tester) async {
        final context = await pumpTheme(tester, scheme);
        final skin = CupertinoSettingsSkin();
        final b = scheme.brightness;

        expect(skin.brightness(context), b);
        expect(skin.primaryColor(context), scheme.primary);
        expect(skin.listBackgroundColor(context), resolve(context, CupertinoColors.systemGroupedBackground, b));
        expect(skin.cellBackgroundColor(context), resolve(context, CupertinoColors.secondarySystemGroupedBackground, b));
        expect(skin.cellBackgroundColor(context, widgetStates: {WidgetState.pressed}), resolve(context, CupertinoColors.systemGrey4, b));
        expect(skin.titleTextColor(context), resolve(context, CupertinoColors.label, b));
        expect(skin.switchActiveTrackColor(context), resolve(context, CupertinoColors.systemGreen, b));
        expect(skin.buttonTextColor(context, type: ButtonType.destructive), resolve(context, CupertinoColors.systemRed, b));
      });
    }

    testWidgets('cupertinoOverrideTheme sets the Cupertino primary colour', (tester) async {
      final context = await pumpTheme(tester, light, cupertino: const CupertinoThemeData(primaryColor: CupertinoColors.systemBlue));
      expect(CupertinoSettingsSkin().primaryColor(context), CupertinoColors.systemBlue.color);
    });

    testWidgets('CupertinoDarkSettingsSkin uses dark colours even in a light theme', (tester) async {
      final context = await pumpTheme(tester, light);
      final skin = CupertinoDarkSettingsSkin();
      expect(skin.brightness(context), Brightness.dark);
      expect(skin.listBackgroundColor(context), CupertinoColors.systemGroupedBackground.darkColor);
      expect(skin.titleTextColor(context), CupertinoColors.label.darkColor);
    });
  });

  group('a full settings screen renders in every skin, light and dark', () {
    final skins = <String, DefaultSkin Function()>{
      'DefaultSkin': DefaultSkin.new,
      'MaterialSettingsSkin': MaterialSettingsSkin.new,
      'MaterialDarkSettingsSkin': MaterialDarkSettingsSkin.new,
      'CupertinoSettingsSkin': CupertinoSettingsSkin.new,
      'CupertinoDarkSettingsSkin': CupertinoDarkSettingsSkin.new,
    };
    for (final entry in skins.entries) {
      for (final scheme in [light, dark]) {
        testWidgets('${entry.key} in ${scheme.brightness.name}', (tester) async {
          await tester.pumpWidget(
            MaterialApp(
              theme: ThemeData(colorScheme: scheme),
              home: Scaffold(
                body: SettingsSkin(
                  delegate: entry.value(),
                  child: SettingsScreen(
                    sections: [
                      SettingsSection(
                        header: 'Header',
                        footer: 'Footer',
                        cells: [
                          DetailsSettingsCell(title: 'Details', subtitle: 'Subtitle', value: 'Value', accessoryType: AccessoryType.disclosure),
                          SwitchSettingsCell(title: 'Switch', value: true, onChanged: (_) {}),
                          SliderSettingsCell(title: 'Slider', value: 0.5, onChanged: (_) {}),
                          SliderSettingsCell(title: 'Disabled slider', value: 0.5, initialStates: {WidgetState.disabled}, onChanged: (_) {}),
                          ButtonSettingsCell(title: 'Normal', type: ButtonType.normal, onPressed: () {}),
                          ButtonSettingsCell(title: 'Destroy', type: ButtonType.destructive, onPressed: () {}),
                          ButtonSettingsCell(title: 'Cancel', type: ButtonType.cancel, onPressed: () {}),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
          expect(tester.takeException(), isNull);
          expect(find.text('Details'), findsOneWidget);
        });
      }
    }
  });
}

const _brand = Color(0xFF8B4513);

class _BrandDefaultSkin extends DefaultSkin {
  @override
  Color primaryColor(BuildContext context, {Set<WidgetState>? widgetStates}) => _brand;
}

class _BrandMaterialSkin extends MaterialSettingsSkin {
  @override
  Color primaryColor(BuildContext context, {Set<WidgetState>? widgetStates}) => _brand;
}

class _BrandCupertinoSkin extends CupertinoSettingsSkin {
  @override
  Color primaryColor(BuildContext context, {Set<WidgetState>? widgetStates}) => _brand;
}
