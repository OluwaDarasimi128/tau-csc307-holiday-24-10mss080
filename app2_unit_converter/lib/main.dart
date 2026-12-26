import 'package:flutter/material.dart';

import 'screens/converter_screen.dart';

void main() => runApp(const StudyToolsApp());

class StudyToolsApp extends StatelessWidget {
  const StudyToolsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Tools',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Unit Converter')),
        body: const ConverterScreen(),
      ),
    );
  }
}
