import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/student.dart';
import '../providers/student_provider.dart';

class StudentFormScreen extends StatefulWidget {
  final Student? student;
  const StudentFormScreen({super.key, this.student});

  @override
  State<StudentFormScreen> createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _roll = TextEditingController();
  final _gpa = TextEditingController();
  String? _department;
  String? _rollError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final student = widget.student;
    if (student != null) {
      _name.text = student.name;
      _roll.text = student.rollNumber;
      _gpa.text = student.gpa.toString();
      _department = student.department;
    }
  }

  @override
  void dispose() {
    _name.dispose(); _roll.dispose(); _gpa.dispose(); super.dispose();
  }

  Future<void> _save() async {
    setState(() => _rollError = null);
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final provider = context.read<StudentProvider>();
      final roll = _roll.text.trim();
      if (await provider.rollNumberExists(roll, exceptId: widget.student?.id)) {
        if (!mounted) return;
        setState(() { _rollError = 'This roll number is already used.'; _saving = false; });
        return;
      }
      final student = Student(
        id: widget.student?.id,
        name: _name.text.trim(),
        rollNumber: roll,
        department: _department!,
        gpa: double.parse(_gpa.text.trim()),
      );
      if (widget.student == null) {
        await provider.addStudent(student);
      } else {
        await provider.updateStudent(student);
      }
      if (!mounted) return;
      Navigator.pop(context, widget.student == null ? 'Student added.' : 'Student updated.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not save student: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final departments = context.watch<StudentProvider>().departments;
    final items = departments.map((department) => department.name).toList();
    if (_department != null && !items.contains(_department)) items.add(_department!);
    return Scaffold(
      appBar: AppBar(title: Text(widget.student == null ? 'Add Student' : 'Edit Student')),
      body: SafeArea(child: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          TextFormField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
            textCapitalization: TextCapitalization.words,
            validator: (value) => value == null || value.trim().isEmpty ? 'Enter a name.' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _roll,
            decoration: InputDecoration(labelText: 'Roll Number', border: const OutlineInputBorder(), errorText: _rollError),
            validator: (value) => value == null || value.trim().isEmpty ? 'Enter a roll number.' : null,
            onChanged: (_) { if (_rollError != null) setState(() => _rollError = null); },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: items.contains(_department) ? _department : null,
            decoration: const InputDecoration(labelText: 'Department', border: OutlineInputBorder()),
            items: items.map((name) => DropdownMenuItem(value: name, child: Text(name))).toList(),
            onChanged: (value) => setState(() => _department = value),
            validator: (value) => value == null || value.isEmpty ? 'Choose a department.' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _gpa,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'GPA (0 to 4)', border: OutlineInputBorder()),
            validator: (value) {
              if (value == null || value.trim().isEmpty) return 'Enter a GPA.';
              final number = double.tryParse(value.trim());
              if (number == null || number < 0 || number > 4) return 'Enter a number from 0 to 4.';
              return null;
            },
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Saving...' : widget.student == null ? 'Save Student' : 'Update Student'),
          ),
        ]),
      )),
    );
  }
}
