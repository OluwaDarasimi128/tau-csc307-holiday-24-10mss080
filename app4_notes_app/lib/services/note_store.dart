import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/note.dart';

/// Stores the entire list as a JSON string on the device.
class NoteStore {
  static const _storageKey = 'pocket_notes_v1';

  Future<List<Note>> load() async {
    final preferences = await SharedPreferences.getInstance();
    final jsonString = preferences.getString(_storageKey);
    if (jsonString == null) return [];
    final decoded = jsonDecode(jsonString) as List<dynamic>;
    return decoded
        .map((item) => Note.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Note> notes) async {
    final preferences = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(notes.map((note) => note.toJson()).toList());
    final saved = await preferences.setString(_storageKey, jsonString);
    if (!saved) throw StateError('Could not save the notes.');
  }
}
