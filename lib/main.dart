import 'package:flutter/material.dart';
import 'package:free_lance/screens/calculator_screen.dart';


void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter M3 Calculator Design',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light, // Change to dark for dark mode
        ),
        useMaterial3: true,
        // Enhance readability with standard font styles
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 54,
            fontWeight: FontWeight.w500,
            letterSpacing: -1.0,
          ),
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w400),
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}
