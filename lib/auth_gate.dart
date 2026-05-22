import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_predictor/widgets/custom_btn.dart';

class AuthGate extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.indigo, Colors.indigoAccent]),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.school, size: 96, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  'UNN Offline Student Predictor',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height/8),

                CustomBtn(text: 'Login', color: Colors.white,
                    bkgColor: Colors.black38,
                    onTap:()=>Get.toNamed('/login')),
                SizedBox(height: 30),

                CustomBtn(text: 'Sign up', color: Colors.white,
                bkgColor: Colors.black,
                onTap:()=>Get.toNamed('/signup')),
                SizedBox(height: 30),

                CustomBtn(text: 'About us', color: Colors.white,
                    bkgColor: Colors.green,
                    onTap:()=>Get.toNamed('/about')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
