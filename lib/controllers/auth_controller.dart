import 'package:get/get.dart';

import '../models/service/auth_service.dart';

class AuthController extends GetxController {
  final auth = AuthService();
  var loggedIn = false.obs;
  var loading = false.obs;


  @override
  void onInit() {
    super.onInit();
    _checkLoggedIn();
  }


  Future<void> _checkLoggedIn() async {
    final email = await auth.currentUserEmail();
    loggedIn.value = email != null;
  }


  Future<bool> signup(String email, String password) async {
    loading.value = true;
    final res = await auth.signUp(email, password);
    loading.value = false;
    if (res) _checkLoggedIn();
    return res;
  }


  Future<bool> login(String email, String password) async {
    loading.value = true;
    final res = await auth.signIn(email, password);
    loading.value = false;
    if (res) _checkLoggedIn();
    return res;
  }


  Future<void> logout() async {
    await auth.signOut();
    loggedIn.value = false;
  }
}