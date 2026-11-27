import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/student.dart';

class DbHelper {
  DbHelper._();
  static final DbHelper instance = DbHelper._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final file = join(await getDatabasesPath(), 'student_records.db');
    _database = await openDatabase(file, version: 1, onCreate: (db, version) async {
      await db.execute('''CREATE TABLE students (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        roll_number TEXT NOT NULL UNIQUE,
        department TEXT NOT NULL,
        gpa REAL NOT NULL
      )''');
      await db.execute('''CREATE TABLE departments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE
      )''');
    });
    return _database!;
  }

  Future<List<Student>> getStudents() async {
    final rows = await (await database).query('students', orderBy: 'name COLLATE NOCASE');
    return rows.map(Student.fromMap).toList();
  }

  Future<int> insertStudent(Student student) async =>
      (await database).insert('students', student.toMap());

  Future<int> updateStudent(Student student) async => (await database).update(
        'students', student.toMap(), where: 'id = ?', whereArgs: [student.id]);

  Future<int> deleteStudent(int id) async =>
      (await database).delete('students', where: 'id = ?', whereArgs: [id]);

  Future<bool> rollNumberExists(String roll, {int? exceptId}) async {
    final rows = await (await database).query('students',
        columns: ['id'], where: 'roll_number = ?${exceptId == null ? '' : ' AND id != ?'}',
        whereArgs: exceptId == null ? [roll] : [roll, exceptId], limit: 1);
    return rows.isNotEmpty;
  }

}
