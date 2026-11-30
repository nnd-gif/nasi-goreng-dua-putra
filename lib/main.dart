import 'package:flutter/material.dart';
import 'login.dart'; // Memanggil file login.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Saya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFF5DEB3),
        scaffoldBackgroundColor: const Color(0xFFF9F3E6),
        useMaterial3: true,
      ),
      home: const LoginPage(), // Arahkan ke LoginPage
    );
  }
}