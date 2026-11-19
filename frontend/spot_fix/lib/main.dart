import 'package:flutter/material.dart';
import 'screens/welcome/welcome_page.dart';

void main() {
  runApp(const SpotFixApp());
}

class SpotFixApp extends StatelessWidget {
  const SpotFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpotFix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: const WelcomePage(),
    );
  }
}
