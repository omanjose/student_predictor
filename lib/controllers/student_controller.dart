import 'dart:io';

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../models/service/database_service.dart';
import '../models/service/ml_service.dart';
import '../models/student_model.dart';

class StudentController extends GetxController {
  var students = <Student>[].obs;
  var loading = false.obs;
  var error = RxnString();
  final ml = MLService();

  @override
  void onInit() {
    super.onInit();
    ml.loadModel();
    loadStudents();
  }

  Future<void> loadStudents() async {
    try {
      loading.value = true;
      final list = await DBProvider.db.getAllStudents();
      students.assignAll(list);
    } catch (e) {
      error.value = 'Failed to load students: \$e';
    } finally {
      loading.value = false;
    }
  }

  Future<void> addStudent({required String studentId, required double attendance, required double ca, required double gpa, required double studyHours}) async {
    try {
      loading.value = true;
      final pred = await ml.predict(attendance: attendance, ca: ca, gpa: gpa, studyHours: studyHours);
      final now = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
      final s = Student(studentId: studentId, attendance: attendance, caScore: ca, gpa: gpa, studyHours: studyHours, prediction: pred, createdAt: now);
      await DBProvider.db.insertStudent(s);
      await loadStudents();
    } catch (e) {
      error.value = 'Failed to add student: \$e';
    } finally {
      loading.value = false;
    }
  }

  Future<void> importCsv() async {
    try {
      loading.value = true;
      FilePickerResult? res = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['csv']);
      if (res == null) return;
      final file = File(res.files.single.path!);
      final content = await file.readAsString();
      final rows = const CsvToListConverter().convert(content, eol: '\n');
      // Expect header: studentId,attendance,caScore,gpa,studyHours
      for (var i = 1; i < rows.length; i++) {
        final row = rows[i];
        final sid = row[0].toString();
        final att = double.tryParse(row[1].toString()) ?? 0.0;
        final ca = double.tryParse(row[2].toString()) ?? 0.0;
        final gpa = double.tryParse(row[3].toString()) ?? 0.0;
        final hrs = double.tryParse(row[4].toString()) ?? 0.0;
        await addStudent(studentId: sid, attendance: att, ca: ca, gpa: gpa, studyHours: hrs);
      }
    } catch (e) {
      error.value = 'Import failed: \$e';
    } finally {
      loading.value = false;
    }
  }

  Future<File?> exportCsv() async {
    try {
      loading.value = true;
      final list = await DBProvider.db.getAllStudents();
      final rows = <List<dynamic>>[];
      rows.add(['studentId', 'attendance', 'caScore', 'gpa', 'studyHours', 'prediction', 'createdAt']);
      for (var s in list) {
        rows.add([s.studentId, s.attendance, s.caScore, s.gpa, s.studyHours, s.prediction, s.createdAt]);
      }
      final csv = const ListToCsvConverter().convert(rows);
      final dir = await getApplicationDocumentsDirectory();
      final path = join(dir.path, 'export_students_\${DateTime.now().millisecondsSinceEpoch}.csv');
      final file = File(path);
      await file.writeAsString(csv);
      return file;
    } catch (e) {
      error.value = 'Export failed: \$e';
      return null;
    } finally {
      loading.value = false;
    }
  }
}
