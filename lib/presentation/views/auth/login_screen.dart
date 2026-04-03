import 'package:flutter/material.dart';
import 'package:frontend_project/data/services/firebase_service.dart';
import 'package:frontend_project/presentation/views/auth/register_screen.dart';
import 'package:frontend_project/presentation/views/home/home_screen.dart';
import 'package:frontend_project/presentation/widgets/custom_button.dart';
import 'package:frontend_project/presentation/widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  FirebaseService firebaseService = FirebaseService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),

              // Title
              Text(
                "Login",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text(
                "Welcome back, please login",
                style: TextStyle(color: Colors.grey),
              ),

              SizedBox(height: 40),

              // Email Field
              CustomTextfield(
                controller: emailController,
                iconData: Icons.email,
                textLabel: "Email",
              ),

              SizedBox(height: 20),

              // Password Field
              CustomTextfield(
                controller: passwordController,
                iconData: Icons.lock,
                textLabel: "Password",
              ),

              SizedBox(height: 30),

              // Login Button
              CustomButton(
                label: "Login",
                onPressed: () async {
                  bool success = await firebaseService.login(
                    emailController.text,
                    passwordController.text,
                  );
                  
                  if (success && mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  } else if (!success && mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Login failed. Please check your credentials.")),
                    );
                  }
                },
              ),

              SizedBox(height: 20),

              // Register
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? "),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegisterScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Spacer(),
              Center(child: Text("Or Continue with")),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("asset/images/logo/google.png", width: 40),
                  Image.asset("asset/images/logo/facebook.png", width: 60),
                  Image.asset("asset/images/logo/apple.png", width: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
