/*
  * 1640705339
  * Jetsada Wijit
*/
import 'screens/login_screen.dart'; // Make sure this matches your file structure
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(), // Point to the new Login Screen
      theme: ThemeData(
        fontFamily: 'Sarabun',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
    );
  }
}
