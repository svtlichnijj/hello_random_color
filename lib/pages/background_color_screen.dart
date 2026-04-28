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
  Color _textColor = Colors.black;

  void _changeColor() {
    setState(() {
      _backgroundColor = _random.nextBool()
          ? _generateRandomColor(opacity: 0.7)
          : _generateRandomColor24Bit(opacity: 0.3);
      _textColor = _getTextColor(_backgroundColor);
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

  String _toHex(Color color) {
    return '#${color.alpha.toRadixString(16).toUpperCase()}'
        '${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }

  String _toARGB(Color color) {
    return 'ARGB: ${color.alpha}, ${color.red}, ${color.green}, ${color.blue}';
  }

  Color _getTextColor(Color bgColor) {
    final brightness = ThemeData.estimateBrightnessForColor(bgColor);
    return brightness == Brightness.dark ? Colors.white : Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          color: _backgroundColor,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Hello there',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: _textColor,
                  ),
                ),
                Text(
                  _toHex(_backgroundColor),
                  style: TextStyle(
                    fontSize: 24,
                    color: _textColor,
                  ),
                ),
                Text(
                  _toARGB(_backgroundColor),
                  style: TextStyle(
                    fontSize: 20,
                    color: _textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
