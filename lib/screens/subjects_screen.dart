import 'package:flutter/material.dart';
import '../models/subject.dart';
import 'add_subject_screen.dart';

class SubjectsScreen extends StatefulWidget {
  final List<Subject> subjects;

  const SubjectsScreen({super.key, required this.subjects});

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  late List<Subject> subjects;

  @override
  void initState() {
    super.initState();
    subjects = widget.subjects;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Subjects')),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];

          return ListTile(
            title: Text(subject.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${subject.code} • ${subject.professor}'),
                SizedBox(height: 4),
                Text(
                  'Attendance: ${subject.attendancePercentage.toStringAsFixed(1)}%',
                  style: TextStyle(
                    color: subject.attendancePercentage < 75 ? Colors.red : Colors.black,
                    fontWeight: subject.attendancePercentage < 75
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                if (subject.attendancePercentage < 75)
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newSubject = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddSubjectScreen()),
          );

          if (newSubject != null) {
            setState(() {
              subjects.add(newSubject);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
