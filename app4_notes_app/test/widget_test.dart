import 'package:app4_notes_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Create, search, pin, complete, edit and delete a note', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    // Give the desktop test a realistic portrait layout with room for scrolling.
    tester.view.physicalSize = const Size(420, 860);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const NotesApp());
    await tester.pumpAndSettle();
    expect(find.text('No notes yet'), findsOneWidget);

    await tester.tap(find.byKey(const Key('new_note')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('save_note')));
    await tester.tap(find.byKey(const Key('save_note')));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a title.'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('note_title')), 'Revision');
    await tester.enterText(
      find.byKey(const Key('note_body')),
      'Read chapter 4',
    );
    await tester.ensureVisible(find.byKey(const Key('save_note')));
    await tester.tap(find.byKey(const Key('save_note')));
    await tester.pumpAndSettle();
    expect(find.text('Revision'), findsOneWidget);

    final search = find.byKey(const Key('search_notes'));
    await tester.enterText(search, 'chapter 4');
    await tester.pumpAndSettle();
    expect(find.text('Revision'), findsOneWidget);
    await tester.enterText(search, 'unmatched');
    await tester.pumpAndSettle();
    expect(find.text('No matching notes'), findsOneWidget);
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();

    final pin = find.byTooltip('Pin note');
    await tester.ensureVisible(pin);
    await tester.tap(pin);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Unpin note'), findsOneWidget);

    final complete = find.byTooltip('Mark complete');
    await tester.ensureVisible(complete);
    await tester.tap(complete);
    await tester.pumpAndSettle();
    expect(find.text('Completed'), findsOneWidget);

    final edit = find.byTooltip('Edit note');
    await tester.ensureVisible(edit);
    await tester.tap(edit);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('note_title')), 'Updated');
    await tester.ensureVisible(find.byKey(const Key('save_note')));
    await tester.tap(find.byKey(const Key('save_note')));
    await tester.pumpAndSettle();
    expect(find.text('Updated'), findsOneWidget);

    // Recreate the widget tree to exercise reading the persisted JSON.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const NotesApp());
    await tester.pumpAndSettle();
    expect(find.text('Updated'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
    expect(find.byTooltip('Unpin note'), findsOneWidget);

    final delete = find.byTooltip('Delete note');
    await tester.ensureVisible(delete);
    await tester.tap(delete);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm_delete')));
    await tester.pumpAndSettle();
    expect(find.text('No notes yet'), findsOneWidget);
  });
}
