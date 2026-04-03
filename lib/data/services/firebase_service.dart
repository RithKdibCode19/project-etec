import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseService {
  FirebaseAuth auth = FirebaseAuth.instance;

  Future<bool> register(String email, String password) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("userEmail", email);
      log("Register Successfuly");
      return true;
    } catch (e) {
      log("Register failed: $e");
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("userEmail", email);
      log("Login Successfuly");
      return true;
    } catch (e) {
      log("Login failed: $e");
      return false;
    }
  }

  Future<bool> checkLoggin() async {
    final user = auth.currentUser;
    return user != null;
  }

  Future<void> logout() async {
    await auth.signOut();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLoggedIn", false);
  }
}
