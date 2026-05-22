import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../user_model.dart';
import 'database_service.dart';

class AuthService {
  final _secure = FlutterSecureStorage();


  static String hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }


  Future<bool> signUp(String email, String password) async {
    final hashed = AuthService.hashPassword(password);
    final u = User(email: email, passwordHash: hashed);
    try {
      await DBProvider.db.createUser(u);
      return true;
    } catch (e) {
      return false;
    }
  }


  Future<bool> signIn(String email, String password) async {
    final u = await DBProvider.db.getUserByEmail(email);
    if (u == null) return false;
    final hashed = AuthService.hashPassword(password);
    if (u.passwordHash == hashed) {
      await _secure.write(key: 'user_email', value: email);
      return true;
    }
    return false;
  }


  Future<void> signOut() async {
    await _secure.delete(key: 'user_email');
  }


  Future<String?> currentUserEmail() async {
    return await _secure.read(key: 'user_email');
  }
}