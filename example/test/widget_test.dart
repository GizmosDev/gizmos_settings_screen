import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gizmos_settings_screen_example/main.dart';

void main() {
  Future<void> startApp(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    useMaterial = true;
    useDarkMode = false;
    ExampleApp.updateSkin();
    await tester.pumpWidget(const ExampleApp());
    await tester.pumpAndSettle();
  }

  Future<void> tapCell(WidgetTester tester, String title) async {
    final cell = find.text(title);
    await tester.scrollUntilVisible(cell, 200, scrollable: find.byType(Scrollable).last);
    await tester.ensureVisible(cell);
    await tester.pumpAndSettle();
    await tester.tap(cell);
    await tester.pumpAndSettle();
  }

  testWidgets('starts on the settings screen', (tester) async {
    await startApp(tester);

    expect(find.text('Gizmos.Dev Settings Screen Example'), findsOneWidget);
    expect(find.text('Theme Options'), findsOneWidget);
    expect(find.text('Switch to Dark'), findsOneWidget);
    expect(find.text('Switch to Cupertino'), findsOneWidget);
  });

  testWidgets('switches between the Material and Cupertino looks', (tester) async {
    await startApp(tester);

    // The theme buttons are at the top of the screen, so they can be tapped without scrolling.
    await tester.tap(find.text('Switch to Cupertino'));
    await tester.pumpAndSettle();
    expect(find.text('Switch to Material'), findsOneWidget);

    await tester.tap(find.text('Switch to Dark'));
    await tester.pumpAndSettle();
    expect(find.text('Switch to Light'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a button cell opens its alert', (tester) async {
    await startApp(tester);

    await tapCell(tester, 'Do something');
    expect(find.text('Did something'), findsOneWidget);

    await tester.tap(find.text('Ok'));
    await tester.pumpAndSettle();
    expect(find.text('Did something'), findsNothing);
  });

  testWidgets('picking a dog breed returns it to the main screen', (tester) async {
    await startApp(tester);

    await tapCell(tester, 'Dog breed');
    expect(find.text('Labrador Retriever'), findsOneWidget);

    await tester.tap(find.text('Labrador Retriever'));
    await tester.pumpAndSettle();
    expect(find.text('Dog Breed'), findsNothing);
    expect(find.text('Labrador Retriever'), findsOneWidget);
    expect(prefs.getString('sampleDogType'), 'labradorRetriever');
  });
}
