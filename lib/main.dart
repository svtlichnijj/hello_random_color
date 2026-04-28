import 'package:flutter/material.dart';
import 'package:hello_random_color/pages/background_color_screen.dart';

void main() {
  runApp(const MyApp());
}

/// Main class
class MyApp extends StatelessWidget {
  /// Main construct
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const BackgroundColorPage(),
    );
  }
}
