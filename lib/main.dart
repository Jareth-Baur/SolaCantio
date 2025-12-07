import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SolaCantioApp());
}

class SolaCantioApp extends StatelessWidget {
  const SolaCantioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SolaCantio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
