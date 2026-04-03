import 'package:flutter/material.dart';
import 'package:frontend_project/data/services/firebase_service.dart';
import 'package:frontend_project/presentation/views/home/home_screen.dart';
import 'package:frontend_project/presentation/widgets/custom_button.dart';
import 'package:frontend_project/presentation/widgets/custom_textfield.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController cfpasswordController = TextEditingController();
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
                "Register",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text(
                "Please register your account and usefull with our application.",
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

              SizedBox(height: 20),

              // Confirm Password Field
              CustomTextfield(
                controller: cfpasswordController,
                iconData: Icons.lock,
                textLabel: "Confirm Password",
              ),

              SizedBox(height: 30),

              // Login Button
              CustomButton(
                label: "Register",
                onPressed: () async {
                  if (passwordController.text != cfpasswordController.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Passwords do not match!")),
                    );
                    return;
                  }
                  
                  bool success = await firebaseService.register(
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
                      SnackBar(content: Text("Registration failed. Please try again.")),
                    );
                  }
                },
              ),

              SizedBox(height: 20),

              // Register
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account? "),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Login",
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
