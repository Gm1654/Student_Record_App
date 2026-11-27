import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/student_provider.dart';
import 'screens/student_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => StudentProvider(),
      child: const StudentRecordsApp(),
    ),
  );
}

class StudentRecordsApp extends StatelessWidget {
  const StudentRecordsApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Student Records',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF315C8C)),
      scaffoldBackgroundColor: const Color(0xFFF6F8FB),
      cardTheme: const CardThemeData(elevation: 0, margin: EdgeInsets.zero),
    ),
    home: const StudentListScreen(),
  );
}
