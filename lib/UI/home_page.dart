import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../controllers/auth_controller.dart';
import '../controllers/student_controller.dart';
import '../controllers/theme_controller.dart';
import '../models/service/database_service.dart';
import '../models/student_model.dart';

class HomePage extends StatelessWidget {
  final StudentController sc = Get.put(StudentController());
  final ThemeController tc = Get.find();
  final AuthController ac = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Dashboard',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout,color: Colors.white,),
            tooltip: 'Logout',
            onPressed: () async =>
                await ac.logout().then((_) => Get.offAllNamed('/auth')),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        tooltip: 'Add Student',
        child: Icon(Icons.add),
        onPressed: () => Get.toNamed('/add'),
      ),
      body: Obx(() {
        if (sc.loading.value) return Center(child: CircularProgressIndicator());
        if (sc.error.value != null) return Center(child: Text(sc.error.value!));
        return RefreshIndicator(
          onRefresh: sc.loadStudents,
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryCard(sc.students),
                SizedBox(height: 16),
                _buildChart(sc.students),
                SizedBox(height: 16),
                _buildActionRow(sc),
                SizedBox(height: 16),
                _buildList(sc),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSummaryCard(List<Student> students) {
    final total = students.length;
    final excellent = students.where((s) => s.prediction == 'Excellent').length;
    final average = students.where((s) => s.prediction == 'Average').length;
    final atrisk = students.where((s) => s.prediction == 'At-Risk').length;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Records',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  '$total',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Excellent: $excellent'),
                Text('Average: $average'),
                Text('At-Risk: $atrisk'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart(List<Student> students) {
    final excellent = students
        .where((s) => s.prediction == 'Excellent')
        .length
        .toDouble();
    final average = students
        .where((s) => s.prediction == 'Average')
        .length
        .toDouble();
    final atrisk = students
        .where((s) => s.prediction == 'At-Risk')
        .length
        .toDouble();
    final total = (excellent + average + atrisk);
    final values = total == 0
        ? [0.0, 0.0, 0.0]
        : [excellent / total, average / total, atrisk / total];
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prediction distribution',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 180,
              child: PieChart(
                PieChartData(
                  sections: List.generate(3, (i) {
                    final color = i == 0
                        ? Colors.green
                        : (i == 1 ? Colors.orange : Colors.red);
                    final title = i == 0
                        ? 'Excellent'
                        : (i == 1 ? 'Average' : 'At-Risk');
                    return PieChartSectionData(
                      color: color,
                      value: values[i] * 100,
                      title: values[i] == 0
                          ? ''
                          : '${(values[i] * 100).toStringAsFixed(0)}%',
                      radius: 50,
                      titleStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  }),
                ),
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _legend(Colors.green, 'Excellent', excellent.toInt()),
                _legend(Colors.orange, 'Average', average.toInt()),
                _legend(Colors.red, 'At-Risk', atrisk.toInt()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _legend(Color color, String label, int count) => Row(
    children: [
      Container(width: 12, height: 12, color: color),
      SizedBox(width: 8),
      Text('$label ($count)'),
    ],
  );

  Widget _buildActionRow(StudentController sc) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () async => await sc.importCsv(),
            icon: Icon(Icons.file_upload),
            label: Text('Import CSV'),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              iconColor: Colors.white,
              backgroundColor: Colors.black
            ),
          ),
        ),
        SizedBox(width: 8),

        Expanded(
          child: FilledButton.icon(
            onPressed: () async {
              final file = await sc.exportCsv();
              if (file != null) {
                await Share.shareXFiles([
                  XFile(file.path),
                ], text: 'Exported student records');
                Get.snackbar('Export', 'CSV exported successfully');
              }
            },
            icon: const Icon(Icons.file_download),
            label: const Text('Export CSV'),
          ),
        ),
      ],
    );
  }

  Widget _buildList(StudentController sc) {
    if (sc.students.isEmpty)
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('No records yet. Tap + to add.'),
        ),
      );
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (_, i) {
        final s = sc.students[i];
        return ListTile(
tileColor: Colors.black38,
          leading: CircleAvatar(child: Text(s.prediction[0]),backgroundColor: Colors.indigo,foregroundColor: Colors.white,),
          title: Text(s.studentId,style: TextStyle(fontWeight: FontWeight.bold),),
          subtitle: Text('Prediction: ${s.prediction} \nGPA: ${s.gpa}',style: TextStyle(fontWeight: FontWeight.bold),),
          trailing: IconButton(
            icon: Icon(Icons.delete),
            onPressed: () => _confirmDelete(s, sc),
          ),
        );
      },
      separatorBuilder: (_, __) => Divider(),
      itemCount: sc.students.length,
    );
  }

  void _confirmDelete(Student s, StudentController sc) {
    Get.defaultDialog(
      title: 'Your Delete Can\'t be undone',
      middleText: 'Delete record for ${s.studentId}?',
      titleStyle: TextStyle(fontSize: 18),
      middleTextStyle: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      cancelTextColor: Colors.black,
      onConfirm: () async {
        Get.back();
        final db = await DBProvider.db.database;
        await db.delete('students', where: 'id=?', whereArgs: [s.id]);
        await sc.loadStudents();
      },
    );
  }
}
