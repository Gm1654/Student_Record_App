import 'package:flutter/material.dart';

import '../models/student.dart';

class StudentDetailsScreen extends StatelessWidget {
  final Student student;
  const StudentDetailsScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Student Details')),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          _Detail(label: 'Name', value: student.name),
          _Detail(label: 'Roll Number', value: student.rollNumber),
          _Detail(label: 'Department', value: student.department),
          _Detail(label: 'GPA', value: student.gpa.toStringAsFixed(2)),
        ]),
      );
}

class _Detail extends StatelessWidget {
  final String label;
  final String value;
  const _Detail({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Card(
        color: Colors.white,
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(title: Text(label), subtitle: Text(value, style: const TextStyle(fontSize: 17))),
      );
}
