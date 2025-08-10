import 'dart:math';
import 'package:flutter/material.dart';

class IconLanguage extends StatelessWidget {
  final Animation<double> animation;

  const IconLanguage({super.key, required this.animation});

  List<String> get techIcons => [
    'assets/icons/firebase.png',
    'assets/icons/kotlin.png',
    'assets/icons/java.png',
    'assets/icons/react.png',
    'assets/icons/flutter.jpg',
    'assets/icons/javascript.png',
    'assets/icons/php.png',
    'assets/icons/sqlite.png',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: 300,
      child: Stack(
        children:
            techIcons.asMap().entries.map((entry) {
              final index = entry.key;
              final icon = entry.value;
              final random = Random(index);
              final double top = random.nextDouble() * 200;
              final double left = random.nextDouble() * 250;
              return AnimatedBuilder(
                animation: animation,
                builder: (context, child) {
                  final offset = 20 * sin(animation.value * 2 * pi + index);
                  return Positioned(
                    top: top + offset,
                    left: left,
                    child: Image.asset(icon, height: 44, width: 44),
                  );
                },
              );
            }).toList(),
      ),
    );
  }
}
