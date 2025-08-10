import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF7A87FB);
  static const second = Color(0xFFFFD49C);
  static const grey = Color(0xFF1C1C1C);
  static const grey1 = Color(0xFF292929);

  static const List<Color> primaryBackground = [
    Color(0xFF7A87FB),
    Color(0xFFFFD49C),
  ];

  static const LinearGradient primaryGradient = LinearGradient(
    colors: primaryBackground,
  );
}
