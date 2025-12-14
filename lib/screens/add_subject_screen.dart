import 'package:flutter/material.dart';
import '../models/subject.dart';

class AddSubjectScreen extends StatefulWidget {
  const AddSubjectScreen({super.key});

  @override
  State<AddSubjectScreen> createState() => _AddSubjectScreenState();
}

class _AddSubjectScreenState extends State<AddSubjectScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _codeController = TextEditingController();
  final _professorController = TextEditingController();
  final _totalClassesController = TextEditingController();
  final _attendedClassesController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _professorController.dispose();
    _totalClassesController.dispose();
    _attendedClassesController.dispose();
    super.dispose();
  }

  void _saveSubject() {
    if (_formKey.currentState!.validate()) {
      final newSubject = Subject(
        id: DateTime.now().toString(),
        name: _nameController.text,
        code: _codeController.text,
        professor: _professorController.text,
        totalClasses: int.tryParse(_totalClassesController.text) ?? 0,
        attendedClasses: int.tryParse(_attendedClassesController.text) ?? 0,
      );

      Navigator.pop(context, newSubject);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Subject')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Subject Name'),
                validator: (value) => value!.isEmpty ? 'Enter a name' : null,
              ),
              TextFormField(
                controller: _codeController,
                decoration: const InputDecoration(labelText: 'Code'),
                validator: (value) => value!.isEmpty ? 'Enter code' : null,
              ),
              TextFormField(
                controller: _professorController,
                decoration: const InputDecoration(labelText: 'Professor'),
                validator: (value) => value!.isEmpty ? 'Enter professor name' : null,
              ),
              TextFormField(
                controller: _totalClassesController,
                decoration: const InputDecoration(labelText: 'Total Classes'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _attendedClassesController,
                decoration: const InputDecoration(labelText: 'Attended Classes'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveSubject,
                child: const Text('Save Subject'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
