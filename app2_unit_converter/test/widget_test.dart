import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/main.dart';

void main() {
  testWidgets('convert Celsius to Fahrenheit', (tester) async {
    await tester.pumpWidget(const StudyToolsApp());
    await tester.enterText(find.byKey(const Key('conversionValue')), '100');
    final button = find.byKey(const Key('convertButton'));
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('212 °F'), findsOneWidget);
    await tester.tap(find.text('CGPA Calculator'));
    await tester.pumpAndSettle();
    expect(find.text('Your academic progress'), findsOneWidget);
  });
}
