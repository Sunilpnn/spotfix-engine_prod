import 'package:flutter/material.dart';
import 'screens/home/ticket_dashboard_page.dart';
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
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101418),
      ),
      home: const WelcomePage(),
      routes: {
        '/dashboard': (context) => TicketDashboardPage(
              
              pageSize: 10,
              initialToggleValue: true,
              onToggleChanged: (isOn) {
                debugPrint('Top toggle state: $isOn');
              },
            ),
      },
    );
  }
}