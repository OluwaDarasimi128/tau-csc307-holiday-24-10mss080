import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/main.dart';

void main() {
  testWidgets('converter and CGPA work through the app UI', (tester) async {
    // Use a narrow mobile viewport to detect overflow or hidden controls.
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StudyToolsApp());

    final value = find.byKey(const Key('conversionValue'));
    await tester.enterText(value, '100');
    final convert = find.byKey(const Key('convertButton'));
    await tester.ensureVisible(convert);
    await tester.tap(convert);
    await tester.pumpAndSettle();
    expect(find.text('212 °F'), findsOneWidget);

    await tester.tap(find.text('CGPA Calculator'));
    await tester.pumpAndSettle();

    final name = find.byKey(const Key('courseName'));
    final credits = find.byKey(const Key('courseCredits'));
    final add = find.byKey(const Key('addCourse'));
    await tester.ensureVisible(name);
    await tester.enterText(name, 'CSC 307');
    await tester.ensureVisible(credits);
    await tester.enterText(credits, '3');
    await tester.ensureVisible(add);
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(find.text('5.00 / 5.00'), findsOneWidget);

    final remove = find.byTooltip('Remove CSC 307');
    await tester.ensureVisible(remove);
    await tester.tap(remove);
    await tester.pumpAndSettle();
    expect(find.text('— / 5.00'), findsOneWidget);

    await tester.tap(find.text('Unit Converter'));
    await tester.pumpAndSettle();
    expect(find.text('212 °F'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty conversion and course fields show validation errors', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const StudyToolsApp());
    final convert = find.byKey(const Key('convertButton'));
    await tester.ensureVisible(convert);
    await tester.tap(convert);
    await tester.pumpAndSettle();
    expect(find.text('Enter a value.'), findsOneWidget);

    await tester.tap(find.text('CGPA Calculator'));
    await tester.pumpAndSettle();
    final add = find.byKey(const Key('addCourse'));
    await tester.ensureVisible(add);
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(find.text('Enter a course name.'), findsOneWidget);
    expect(find.text('Enter a positive whole number.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
