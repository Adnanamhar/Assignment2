import 'package:flutter/material.dart';
import 'login_screen.dart'; // Impor file login Anda

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinema App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Set tema default untuk scaffold
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(), // Mulai dari LoginScreen
    );
  }
}
