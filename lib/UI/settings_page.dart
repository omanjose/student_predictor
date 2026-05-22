import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/student_controller.dart';
import '../controllers/theme_controller.dart';
import '../models/service/database_service.dart';

class SettingsPage extends StatelessWidget {
  final ThemeController tc = Get.put(ThemeController());
  final StudentController sc = Get.put(StudentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => SwitchListTile(
                title: Text('Dark Theme'),
                value: tc.isDark.value,
                onChanged: (_) => tc.toggleTheme(),
              ),
            ),
            ListTile(
              leading: Icon(Icons.restore),
              title: Text('Reset Database'),
              subtitle: Text('Delete all local records'),
              onTap: () => _confirmReset(context),
            ),
            ListTile(
              leading: Icon(Icons.model_training),
              title: Text('Reload ML Model'),
              subtitle: Text('Attempt to reload TFLite model from assets'),
              onTap: () async {
                await sc.ml.loadModel();
                Get.snackbar(
                  'Model',
                  sc.ml.isReady ? 'Model loaded' : 'Fallback only',
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _confirmReset(BuildContext context) {
    Get.defaultDialog(
      title: 'Reset Database',
      middleText: 'This will delete all local records. Continue?',
      textConfirm: 'Yes',
      textCancel: 'No',
      onConfirm: () async {
        final db = await DBProvider.db.database;
        await db.delete('students');
        Get.back();
        Get.snackbar(
          'Reset',
          'All records deleted',
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.find<StudentController>().loadStudents();
      },
    );
  }
}
