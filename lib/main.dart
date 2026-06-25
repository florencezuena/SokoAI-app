import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/sign_in_screen.dart';

void main() {
  runApp(const SokoAIApp());
}

class SokoAIApp extends StatelessWidget {
  const SokoAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SokoAI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A2540),
          brightness: Brightness.dark,
          primary: const Color(0xFF0A2540),
          secondary: const Color(0xFF00C853),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0A2540),
      ),
      home: const WelcomeScreen(),
    );
  }
}