import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'models/subject.dart';

void main() {
  runApp(const UniversityPlannerApp());
}

class UniversityPlannerApp extends StatelessWidget {
  const UniversityPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initial subjects
    final subjects = [
      Subject(
        id: 'sub1',
        name: 'Operating Systems',
        code: 'CS301',
        professor: 'Dr. Rao',
        totalClasses: 20,
        attendedClasses: 15,
      ),
    ];

    return MaterialApp(
      home: DashboardScreen(subjects: subjects),
    );
  }
}
