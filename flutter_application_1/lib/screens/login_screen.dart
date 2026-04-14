import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'signup_screen.dart';
import 'reset_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); // Thêm FormKey theo yêu cầu Lab
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form( // Bọc trong Form
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Login",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 30),
                const Icon(Icons.person_outline, size: 120, color: Colors.black),
                const SizedBox(height: 40),

                // Thay TextField thành TextFormField cho Email
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "test@gmail.com",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'The field cannot be empty';
                    }
                    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                    if (!emailRegex.hasMatch(value)) {
                      return 'Invalid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Thay TextField thành TextFormField cho Password
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    hintText: "********",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'The field cannot be empty';
                    }
                    if (value.length < 7) {
                      return 'The password must contain at least 7 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                // Nút Sign In
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () async {
                      // Kiểm tra Form hợp lệ trước khi gọi API
                      if (_formKey.currentState!.validate()) {
                        await api.send("login", {
                          "email": emailController.text,
                          "password": passwordController.text,
                        });

                        if (!mounted) return;
                        
                        // Hiển thị Dialog thành công theo đúng ảnh chụp Lab
                        showDialog(
                          context: context,
                          builder: (_) => const AlertDialog(
                            title: Text('Successfully'),
                            content: Text("Authorization data has been sent"),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF3E5F5),
                      foregroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    ),
                    child: const Text("Sign in", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 15),

                // Nút Sign Up
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen()));
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    ),
                    child: const Text("Sign up", style: TextStyle(color: Colors.deepPurple)),
                  ),
                ),
                const SizedBox(height: 20),

                // Nút Forgot Password
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ResetPasswordScreen()));
                  },
                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}