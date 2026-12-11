import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:gizmos_settings_screen/gizmos_settings_screen.dart';

/// Regression tests for `keyline()`: it must size itself from the width it's given (not the whole screen), so a
/// parent narrower than the screen (e.g. a horizontal safe-area inset) or a zero-width first frame doesn't throw.
void main() {
  final skins = <String, DefaultSkin Function()>{
    'DefaultSkin': DefaultSkin.new,
    'MaterialSettingsSkin': MaterialSettingsSkin.new,
    'MaterialDarkSettingsSkin': MaterialDarkSettingsSkin.new,
    'CupertinoSettingsSkin': CupertinoSettingsSkin.new,
    'CupertinoDarkSettingsSkin': CupertinoDarkSettingsSkin.new,
  };

  Future<void> pumpKeyline(WidgetTester tester, DefaultSkin skin, {required double parentWidth, required double indent}) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: parentWidth,
              child: Builder(
                builder: (context) => skin.keyline(context, key: const Key('keyline'), indent: indent),
              ),
            ),
          ),
        ),
      ),
    );
  }

  for (final entry in skins.entries) {
    group(entry.key, () {
      // SettingsSection wraps its cells (and so the keylines) in an IntrinsicHeight, so keyline() must support intrinsic
      // sizing (e.g. no LayoutBuilder), and must fit a parent narrower than the screen (e.g. a horizontal safe-area inset).
      for (final width in [300.0, 0.0]) {
        testWidgets('renders a full SettingsScreen in a $width-wide parent', (tester) async {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: Align(
                  alignment: Alignment.topLeft,
                  child: SizedBox(
                    width: width,
                    child: SettingsSkin(
                      delegate: entry.value(),
                      child: SettingsScreen(
                        sections: [
                          SettingsSection(
                            header: 'First',
                            footer: 'Footer',
                            cells: [
                              DetailsSettingsCell(title: 'One'),
                              DetailsSettingsCell(title: 'Two', subtitle: 'Subtitle'),
                              DetailsSettingsCell(title: 'Three', value: 'Value'),
                            ],
                          ),
                          SettingsSection(
                            header: 'Second',
                            cells: [DetailsSettingsCell(title: 'Four')],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );

          expect(tester.takeException(), isNull);
          if (width > 0) {
            expect(find.text('One'), findsOneWidget);
            expect(find.text('Four'), findsOneWidget);
          }
        });
      }

      for (final indent in [0.0, 20.0]) {
        testWidgets('fits a parent narrower than the screen (indent $indent)', (tester) async {
          await pumpKeyline(tester, entry.value(), parentWidth: 300, indent: indent);

          expect(tester.takeException(), isNull);
          expect(tester.getSize(find.byKey(const Key('keyline'))).width, lessThanOrEqualTo(300));
        });

        testWidgets('does not throw with a zero-width parent (indent $indent)', (tester) async {
          await pumpKeyline(tester, entry.value(), parentWidth: 0, indent: indent);

          expect(tester.takeException(), isNull);
        });
      }
    });
  }
}
