import 'package:flutter/material.dart';

import 'screens/cgpa_screen.dart';
import 'screens/converter_screen.dart';

void main() => runApp(const StudyToolsApp());

class StudyToolsApp extends StatelessWidget {
  const StudyToolsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF00695C));
    return MaterialApp(
      title: 'Study Tools',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF7F9F8),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Study Tools'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Unit Converter', icon: Icon(Icons.straighten)),
                Tab(text: 'CGPA Calculator', icon: Icon(Icons.school_outlined)),
              ],
            ),
          ),
          body: const TabBarView(children: [ConverterScreen(), CgpaScreen()]),
        ),
      ),
    );
  }
}
