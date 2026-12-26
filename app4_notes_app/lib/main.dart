import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'services/note_store.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pocket Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF125F65)),
        useMaterial3: true,
      ),
      home: HomeScreen(store: NoteStore()),
    );
  }
}
