import 'package:flutter/material.dart';

/// Every colour in the app, taken from the Figma file.
abstract final class AppColors {
  static const Color background = Color(0xFF0A0E21);
  static const Color surface = Color(0xFF1A1F38);
  static const Color surfaceHighlight = Color(0xFF252B49);

  static const Color accent = Color(0xFFF10606);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFC6C7CD);
  static const Color textMuted = Color(0xFF8C93B4);

  static const Color sliderInactiveTrack = Color(0xFF54576A);

  static const Color underweight = Color(0xFF4FC3F7);
  static const Color normal = Color(0xFF09FF7A);
  static const Color overweight = Color(0xFFFFB020);
  static const Color obese = Color(0xFFF10606);
}
