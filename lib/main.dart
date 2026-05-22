import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'UI/about_page.dart';
import 'UI/add_student_page.dart';
import 'UI/home_page.dart';
import 'UI/login_page.dart';
import 'UI/settings_page.dart';
import 'UI/signup_page.dart';
import 'UI/splash_screen.dart';
import 'auth_gate.dart';
import 'controllers/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ThemeController themeController = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'UNN Offline Predictor (Enhanced)',
        theme: ThemeData.light().copyWith(primaryColor: Colors.indigo),
        darkTheme: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.fromSwatch().copyWith(
            secondary: Colors.indigoAccent,
          ),
        ),
        themeMode: themeController.isDark.value
            ? ThemeMode.dark
            : ThemeMode.light,
        initialRoute: '/splash',
        getPages: [
          GetPage(name: '/splash', page: () => SplashScreen()),
          GetPage(name: '/auth', page: () => AuthGate()),
          GetPage(name: '/login', page: () => LoginPage()),
          GetPage(name: '/signup', page: () => SignupPage()),
          GetPage(name: '/home', page: () => HomePage()),
          GetPage(name: '/add', page: () => AddStudentPage()),
          GetPage(name: '/about', page: () => AboutPage()),
          GetPage(name: '/settings', page: () => SettingsPage()),
        ],
      ),
    );
  }
}
