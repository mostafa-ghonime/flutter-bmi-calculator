import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// WHO adult BMI bands, with the colour and copy the result screen shows.
enum BmiCategory {
  underweight(
    'UNDERWEIGHT',
    AppColors.underweight,
    'You are below the healthy weight range. A little more food and '
        'strength training goes a long way.',
  ),
  normal(
    'NORMAL',
    AppColors.normal,
    'You are in the healthy weight range for your height. '
        'Keep doing what you are doing.',
  ),
  overweight(
    'OVERWEIGHT',
    AppColors.overweight,
    'You are above the healthy weight range. Small, steady changes to '
        'food and daily movement bring it down.',
  ),
  obese(
    'OBESE',
    AppColors.obese,
    'You are well above the healthy weight range. A doctor or dietitian '
        'can help you plan a safe way down.',
  );

  const BmiCategory(this.label, this.color, this.description);

  final String label;
  final Color color;
  final String description;

  /// The band a BMI value falls in: <18.5, 18.5-24.9, 25-29.9, 30+.
  static BmiCategory fromBmi(double bmi) {
    if (bmi < 18.5) return BmiCategory.underweight;
    if (bmi < 25) return BmiCategory.normal;
    if (bmi < 30) return BmiCategory.overweight;
    return BmiCategory.obese;
  }
}
