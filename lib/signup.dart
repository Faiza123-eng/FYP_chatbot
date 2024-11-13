import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupPage extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController birthdateController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();

  SignupPage({super.key});

  void signup(BuildContext context) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      Navigator.pop(context); // Navigate to login or home
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Signup failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.all(8.0), // Add some padding around the icon
          decoration: const BoxDecoration(
            color: Colors.white, // White background color for the icon
            shape: BoxShape.circle, // Make it circular
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF4E5D6A)), // Arrow icon color to match app theme
            onPressed: () => Navigator.pop(context),
          ),
        ),
        backgroundColor: Colors.transparent, // Set AppBar background to transparent
        elevation: 0, // Remove shadow
      ),
      extendBodyBehindAppBar: true, // Makes body extend behind the AppBar
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.white], // Custom background if needed
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12.0), // Reduced padding
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/intro_img.png',
                    height: 80, // Reduced image height
                    width: 80, // Reduced image width
                  ),
                  const SizedBox(height: 8), // Reduced spacing
                  const Text(
                    "Welcome to Heart Heart",
                    style: TextStyle(
                      fontSize: 18, // Reduced font size
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4E5D6A),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      labelStyle: const TextStyle(fontSize: 14), // Reduced font size
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8), // Reduced border radius
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: const TextStyle(fontSize: 14), // Reduced font size
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      labelStyle: const TextStyle(fontSize: 14), // Reduced font size
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: birthdateController,
                    decoration: InputDecoration(
                      labelText: 'Birthdate (mm/dd/yyyy)',
                      labelStyle: const TextStyle(fontSize: 14), // Reduced font size
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      suffixIcon: const Icon(Icons.calendar_today, size: 18), // Reduced icon size
                    ),
                    keyboardType: TextInputType.datetime,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: contactNumberController,
                    decoration: InputDecoration(
                      labelText: 'Trusted Contact Number',
                      labelStyle: const TextStyle(fontSize: 14), // Reduced font size
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => signup(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4E5D6A),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12), // Reduced padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(fontSize: 16, color: Colors.white), // Reduced font size
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context); // Navigate back to login page
                    },
                    child: const Text(
                      'Already have an account? Login',
                      style: TextStyle(
                        fontSize: 14, // Reduced font size
                        color: Colors.lightBlueAccent,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
