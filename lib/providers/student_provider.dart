import 'package:flutter/foundation.dart';

import '../database/db_helper.dart';
import '../models/department.dart';
import '../models/student.dart';

class StudentProvider extends ChangeNotifier {
  final DbHelper _db = DbHelper.instance;
  List<Student> students = [];
  final List<Department> departments = const [
    Department(name: 'Software Engineering'),
    Department(name: 'Computer Science'),
    Department(name: 'Information Technology'),
    Department(name: 'Business Administration'),
    Department(name: 'Electrical Engineering'),
  ];
  String searchText = '';
  String sortBy = 'name';
  String? lastError;

  List<Student> get visibleStudents {
    final query = searchText.trim().toLowerCase();
    final result = students.where((student) =>
        student.name.toLowerCase().contains(query) ||
        student.rollNumber.toLowerCase().contains(query)).toList();
    if (sortBy == 'gpa') {
      result.sort((a, b) => a.gpa.compareTo(b.gpa));
    } else if (sortBy == 'roll_number') {
      result.sort((a, b) => a.rollNumber.toLowerCase().compareTo(b.rollNumber.toLowerCase()));
    } else {
      result.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    }
    return result;
  }

  Future<void> loadStudents() async {
    try {
      students = await _db.getStudents();
      lastError = null;
    } catch (e) {
      lastError = 'Could not load students: $e';
    }
    notifyListeners();
  }

  void setSearch(String value) { searchText = value; notifyListeners(); }
  void setSort(String value) { sortBy = value; notifyListeners(); }

  Future<void> addStudent(Student student) async {
    await _db.insertStudent(student);
    await loadStudents();
  }

  Future<void> updateStudent(Student student) async {
    await _db.updateStudent(student);
    await loadStudents();
  }

  Future<void> deleteStudent(int id) async {
    await _db.deleteStudent(id);
    await loadStudents();
  }

  Future<bool> rollNumberExists(String roll, {int? exceptId}) =>
      _db.rollNumberExists(roll, exceptId: exceptId);
}
