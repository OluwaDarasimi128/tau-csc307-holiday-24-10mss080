import 'package:app4_notes_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Pocket Notes opens', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const NotesApp());
    await tester.pumpAndSettle();
    expect(find.text('Pocket Notes'), findsOneWidget);
  });
}
