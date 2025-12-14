import 'package:flutter/material.dart';
import '../models/subject.dart';
import 'subjects_screen.dart';

class DashboardScreen extends StatefulWidget {
  final List<Subject> subjects;

  const DashboardScreen({super.key, required this.subjects});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List<Subject> subjects;

  @override
  void initState() {
    super.initState();
    subjects = widget.subjects;
  }

  double get overallAttendance {
    if (subjects.isEmpty) return 100;
    final totalClasses = subjects.fold<int>(0, (sum, s) => sum + s.totalClasses);
    final attended = subjects.fold<int>(0, (sum, s) => sum + s.attendedClasses);
    if (totalClasses == 0) return 100;
    return (attended / totalClasses) * 100;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: () async {
                final updatedSubjects = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubjectsScreen(subjects: subjects),
                  ),
                );

                if (updatedSubjects != null) {
                  setState(() {
                    subjects = List<Subject>.from(updatedSubjects);
                  });
                }
              },
              child: Text('Manage Subjects'),
            ),
            SizedBox(height: 20),
            Card(
              color: overallAttendance < 75 ? Colors.red[100] : Colors.green[100],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Overall Attendance',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${overallAttendance.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: overallAttendance < 75 ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Subjects',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: subjects.length,
                itemBuilder: (context, index) {
                  final s = subjects[index];
                  return ListTile(
                    title: Text(s.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${s.code} • ${s.professor}'),
                        SizedBox(height: 4),
                        Text(
                          'Attendance: ${s.attendancePercentage.toStringAsFixed(1)}%',
                          style: TextStyle(
                            color: s.attendancePercentage < 75 ? Colors.red : Colors.black,
                            fontWeight: s.attendancePercentage < 75
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        if (s.attendancePercentage < 75)
                          Text(
                            '⚠️ Low attendance!',
                            style: TextStyle(color: Colors.red),
                          ),
                      ],
                    ),
                    isThreeLine: true,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
