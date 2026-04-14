import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DoAn',

      routes: {
        '/login': (context) => LoginScreen(), // ✅ bỏ const
        '/home': (context) => const MainScreen(),
      },

      initialRoute: '/login',
    );
  }
}