import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/bmi/presentation/bmi_input_page.dart';

/// The app shell: one theme, one entry screen.
class BmiCalculatorApp extends StatelessWidget {
  const BmiCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const BmiInputPage(),
    );
  }
}
