import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_predictor/widgets/custom_btn.dart';

import '../controllers/auth_controller.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final AuthController ac = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black87,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        title: Text(
          'Login',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _body(),
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsetsDirectional.only(top: 50),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(180),
                color: Colors.black,
              ),
              height: 150,
              width: 150,
              child: Icon(
                Icons.school_outlined,
                size: 120,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Login using your credentials',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 30),
            TextFormField(
              controller: emailCtrl,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: passCtrl,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: Icon(Icons.lock_outline),
              ),
              obscureText: true,
            ),
            SizedBox(height: 20),
            Obx(
              () => ac.loading.value
                  ? CircularProgressIndicator()
                  : CustomBtn(
                      onTap: _login,
                      text: 'Login',
                      color: Colors.white,
                      bkgColor: Colors.black,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _login() async {
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text.trim();
    if (email.isEmpty || pass.isEmpty) {
      Get.snackbar('Error', 'Provide credentials',colorText: Colors.white,backgroundColor: Colors.black);
    } else {
      final ok = await ac.login(email, pass);
      if (ok) {
        Get.offAllNamed('/home');
      } else {
        Get.snackbar('Failed', 'Invalid credentials', colorText: Colors.white,
            backgroundColor: Colors.black);
      }
    }
  }
}
