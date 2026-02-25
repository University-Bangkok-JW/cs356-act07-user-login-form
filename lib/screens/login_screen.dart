/*
  * 1640705339
  * Jetsada Wijit
*/
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Step 1: Create a GlobalKey to act as the "remote control" for the Form
  final _formKey = GlobalKey<FormState>();

  // Step 2: Create TextEditingControllers to read the text
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Step 3: Crucial Rule - Dispose controllers to prevent memory leaks
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Triggering the Validation & Showing Feedback
  void _login() {
    // Call .validate() to check all fields
    if (_formKey.currentState!.validate()) {
      // If valid -> UI updates automatically. Developer proceeds to process data.

      // Non-blocking user feedback: SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Logging in... Please wait.')),
      );

      // Blocking user feedback: AlertDialog
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Login Successful'),
            content: Text('Welcome, ${_emailController.text}!'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Login'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            // The Form Widget acts as a container for multiple input fields
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/post_image.png',
                    height: 150,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.school, size: 100, color: Colors.red),
                  ),
                  const SizedBox(height: 32),

                  // Upgraded from TextField to TextFormField for validation
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress, // Adds the '@' symbol to keyboard
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(), // Makes it look professional
                    ),
                    // Validator function
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email'; // Text turns red
                      } else if (!value.contains('@')) {
                        return 'Please enter a valid email format';
                      }
                      return null; // Valid
                    },
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _passwordController,
                    obscureText: true, // Hides the password characters
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _login, // Connects button to our validation logic
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Submit', style: TextStyle(fontSize: 18)),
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
