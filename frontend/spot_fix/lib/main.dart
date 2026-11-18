// main.dart

import 'package:flutter/material.dart';

import 'package:spot_fix/screens/home/dashboard_layout.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spot Fix',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Set DashboardLayout as the landing page
      home: const DashboardLayout(),
    );
  }
}