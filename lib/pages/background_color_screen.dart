import 'dart:math';

import 'package:flutter/material.dart';

/// Screen with dynamic background
class BackgroundColorPage extends StatefulWidget {
  /// BackgroundColorScreen constructor
  const BackgroundColorPage({super.key});

  @override
  State<BackgroundColorPage> createState() => _BackgroundColorPageState();
}

class _BackgroundColorPageState extends State<BackgroundColorPage> {
  final Random _random = Random();

  Color _backgroundColor = Colors.white;

  void _changeColor() {
    setState(() {
      _backgroundColor = _random.nextBool()
          ? _generateRandomColor()
          : _generateRandomColor24Bit();
    });
  }

  Color _generateRandomColor({double opacity = 1.0}) {
    return Color.fromRGBO(
      _random.nextInt(256),
      _random.nextInt(256),
      _random.nextInt(256),
      opacity,
    );
  }

  Color _generateRandomColor24Bit({double opacity = 1.0}) {
    return Color(_random.nextInt(16777216)).withOpacity(opacity);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text('Typing everyware'),
        ),
        backgroundColor: _backgroundColor,
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'Hello there',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
