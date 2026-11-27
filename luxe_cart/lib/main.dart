import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const LuxeCartApp());
}

class LuxeCartApp extends StatelessWidget {
  const LuxeCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'LuxeCart',

      theme: ThemeData(
        brightness: Brightness.dark,

        scaffoldBackgroundColor:
            const Color(0xFF0E0C15),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9C6BFF),
          brightness: Brightness.dark,
        ),

        useMaterial3: true,
      ),

      home: const HomeScreen(),
    );
  }
}