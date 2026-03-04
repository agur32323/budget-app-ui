import 'package:flutter/material.dart';

class AppColors {
  // Premium dark
  static const background = Color(0xFF0B0F17);
  static const card = Color(0xFF101826);
  static const border = Color(0x22FFFFFF);

  static const textPrimary = Color(0xFFEAF0FF);
  static const textSecondary = Color(0xFF9AA7C2);

  // Accent set
  static const accent = Color(0xFF7C5CFF); // purple premium
  static const green = Color(0xFF2BE39C);
  static const red = Color(0xFFFF4D5E);
  static const amber = Color(0xFFFFC14A);
  static const blue = Color(0xFF4DA3FF);

  static Color chipBg(Color c) => c.withOpacity(0.12);
}
