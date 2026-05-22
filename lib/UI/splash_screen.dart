import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthController ac = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), () async {
      final logged = ac.loggedIn.value;
      if (logged)
        Get.offNamed('/home');
      else
        Get.offNamed('/auth');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _build());
  }

  Widget _build() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.indigo, Colors.indigoAccent]),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.school, size: 96, color: Colors.white),
            SizedBox(height: 8),
            Text(
              'Offline Student Predictor',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
