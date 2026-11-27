import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/student.dart';
import '../providers/student_provider.dart';
import 'student_details_screen.dart';
import 'student_form_screen.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<StudentProvider>();
      provider.loadStudents();
    });
  }

  Future<void> _delete(Student student) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text('Delete ${student.name} from the records?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await context.read<StudentProvider>().deleteStudent(student.id!);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Student deleted.')));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not delete student: $e')));
    }
  }

  Future<void> _openForm([Student? student]) async {
    final message = await Navigator.push<String>(context,
        MaterialPageRoute(builder: (_) => StudentFormScreen(student: student)));
    if (!mounted || message == null) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Student Records')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(), icon: const Icon(Icons.add), label: const Text('Add Student')),
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(children: [
              TextField(
                onChanged: provider.setSearch,
                decoration: InputDecoration(
                  hintText: 'Search name or roll number',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 10),
              Row(children: [
                const Text('Sort by', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: provider.sortBy,
                  items: const [
                    DropdownMenuItem(value: 'name', child: Text('Name')),
                    DropdownMenuItem(value: 'roll_number', child: Text('Roll number')),
                    DropdownMenuItem(value: 'gpa', child: Text('GPA')),
                  ],
                  onChanged: (value) { if (value != null) provider.setSort(value); },
                ),
              ]),
            ]),
          ),
          if (provider.lastError != null)
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(provider.lastError!, style: const TextStyle(color: Colors.deepOrange))),
          Expanded(
            child: provider.students.isEmpty
                ? const Center(child: Text('No students yet. Tap Add Student to begin.'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    itemCount: provider.visibleStudents.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final student = provider.visibleStudents[index];
                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                          title: Text(student.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text('${student.rollNumber}  •  ${student.department}\nGPA ${student.gpa.toStringAsFixed(2)}'),
                          isThreeLine: true,
                          onTap: () => Navigator.push(context, MaterialPageRoute(
                              builder: (_) => StudentDetailsScreen(student: student))),
                          trailing: Wrap(children: [
                            IconButton(tooltip: 'Edit', icon: const Icon(Icons.edit_outlined), onPressed: () => _openForm(student)),
                            IconButton(tooltip: 'Delete', icon: const Icon(Icons.delete_outline), onPressed: () => _delete(student)),
                          ]),
                        ),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}
