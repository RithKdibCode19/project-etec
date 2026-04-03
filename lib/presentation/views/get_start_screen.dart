import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:frontend_project/presentation/views/auth/login_screen.dart';
import 'package:frontend_project/presentation/views/home/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GetStartScreen extends StatefulWidget {
  const GetStartScreen({super.key});

  @override
  State<GetStartScreen> createState() => _GetStartScreenState();
}

class _GetStartScreenState extends State<GetStartScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    await Future.delayed(Duration(seconds: 3));
    
    // Check if user is currently authenticated in Firebase
    User? currentUser = FirebaseAuth.instance.currentUser;
    
    // Also check SharedPreferences for saved login state
    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
    
    if (!mounted) return;
    
    // If Firebase has active session AND SharedPreferences shows logged in
    if (currentUser != null && isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image.asset("asset/images/logo/logo.png")),
    );
  }
}
