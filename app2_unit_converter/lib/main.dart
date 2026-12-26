import 'package:flutter/material.dart';

import 'screens/cgpa_screen.dart';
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
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Study Tools'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Unit Converter'),
                Tab(text: 'CGPA Calculator'),
              ],
            ),
          ),
          body: const TabBarView(children: [ConverterScreen(), CgpaScreen()]),
        ),
      ),
    );
  }
}
