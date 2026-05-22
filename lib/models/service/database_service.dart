import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../student_model.dart';
import '../user_model.dart';

class DBProvider {
  DBProvider._();
  static final DBProvider db = DBProvider._();
  Database? _database;


  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }


  Future<Database> initDB() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'unn_enhanced.db');
    return await openDatabase(path, version: 1, onCreate: (Database db, int version) async {
      await db.execute('''
CREATE TABLE users (
id INTEGER PRIMARY KEY AUTOINCREMENT,
email TEXT UNIQUE,
passwordHash TEXT
)
''');
      await db.execute('''
CREATE TABLE students (
id INTEGER PRIMARY KEY AUTOINCREMENT,
studentId TEXT UNIQUE,
attendance REAL,
caScore REAL,
gpa REAL,
studyHours REAL,
prediction TEXT,
createdAt TEXT
)
''');
    });
  }


// User ops
  Future<int> createUser(User u) async {
    final db = await database;
    return await db.insert('users', u.toMap(), conflictAlgorithm: ConflictAlgorithm.abort);
  }


  Future<User?> getUserByEmail(String email) async {
    final db = await database;
    final res = await db.query('users', where: 'email = ?', whereArgs: [email]);
    if (res.isEmpty) return null;
    return User.fromMap(res.first);
  }


// Student ops
  Future<int> insertStudent(Student s) async {
    final db = await database;
    return await db.insert('students', s.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }


  Future<List<Student>> getAllStudents() async {
    final db = await database;
    final res = await db.query('students', orderBy: 'createdAt DESC');
    return res.map((m) => Student.fromMap(m)).toList();
  }


  Future<void> clearStudents() async {
    final db = await database;
    await db.delete('students');
  }
}