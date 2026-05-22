import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/student_controller.dart';

class AddStudentPage extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController idCtrl = TextEditingController();
  final TextEditingController attendanceCtrl = TextEditingController();
  final TextEditingController caCtrl = TextEditingController();
  final TextEditingController gpaCtrl = TextEditingController();
  final TextEditingController hoursCtrl = TextEditingController();
  final StudentController sc = Get.put(StudentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Student',style: TextStyle(color: Colors.white),),
      backgroundColor: Colors.black,
      leading: IconButton(onPressed: ()=>Get.back(), icon: Icon(Icons.arrow_back_ios,color: Colors.white,)),),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: idCtrl,
                decoration: InputDecoration(
                  labelText: 'Student ID',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? 'Please enter student id'
                    : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: attendanceCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Attendance (%)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter attendance';
                  final n = double.tryParse(v);
                  if (n == null || n < 0 || n > 100) return 'Enter 0-100';
                  return null;
                },
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: caCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Continuous Assessment Score (0-100)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter CA score';
                  final n = double.tryParse(v);
                  if (n == null || n < 0 || n > 100) return 'Enter 0-100';
                  return null;
                },
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: gpaCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'GPA (e.g., 4.0 or 3.5)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter GPA';
                  final n = double.tryParse(v);
                  if (n == null || n < 0 || n > 6) return 'Enter plausible GPA';
                  return null;
                },
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: hoursCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Study hours/week',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter study hours';
                  final n = double.tryParse(v);
                  if (n == null || n < 0 || n > 168)
                    return 'Enter plausible hours';
                  return null;
                },
              ),
              SizedBox(height: 25),
              Obx(() {
                if (sc.loading.value) return CircularProgressIndicator();
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white
                    ),
                    child: Text('Predict & Save'),
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) return;
                      try {
                        await sc.addStudent(
                          studentId: idCtrl.text.trim(),
                          attendance: double.parse(attendanceCtrl.text.trim()),
                          ca: double.parse(caCtrl.text.trim()),
                          gpa: double.parse(gpaCtrl.text.trim()),
                          studyHours: double.parse(hoursCtrl.text.trim()),
                        );
                        Get.back();
                        Get.snackbar(
                          'Success',
                          'Record saved',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      } catch (e) {
                        Get.snackbar(
                          'Error',
                          'Failed to save: \$e',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
