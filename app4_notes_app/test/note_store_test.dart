import 'package:app4_notes_app/models/note.dart';
import 'package:app4_notes_app/services/note_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final sample = Note(
    id: '1',
    title: 'Study Flutter',
    body: 'Review stateful widgets',
    timestamp: DateTime(2026, 12, 25, 12),
    isPinned: true,
    isCompleted: true,
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Note JSON round trip preserves all fields', () {
    final restored = Note.fromJson(sample.toJson());
    expect(restored.id, sample.id);
    expect(restored.title, sample.title);
    expect(restored.body, sample.body);
    expect(restored.timestamp, sample.timestamp);
    expect(restored.isPinned, isTrue);
    expect(restored.isCompleted, isTrue);
  });

  test('Empty store returns an empty list', () async {
    expect(await NoteStore().load(), isEmpty);
  });

  test('Saves and reloads notes through another store instance', () async {
    await NoteStore().save([sample]);
    final loaded = await NoteStore().load();
    expect(loaded, hasLength(1));
    expect(loaded.single.toJson(), sample.toJson());
  });

  test('Edited and deleted entries persist', () async {
    final store = NoteStore();
    await store.save([sample]);
    await store.save([sample.copyWith(title: 'Updated', isPinned: false)]);
    expect((await store.load()).single.title, 'Updated');
    expect((await store.load()).single.isPinned, isFalse);
    await store.save([]);
    expect(await store.load(), isEmpty);
  });
}
