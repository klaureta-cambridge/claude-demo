import 'package:flutter/material.dart';
import 'features/team_treat_picker/presentation/pages/team_treat_picker_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Team Treat Picker',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TeamTreatPickerPage(),
    );
  }
}
