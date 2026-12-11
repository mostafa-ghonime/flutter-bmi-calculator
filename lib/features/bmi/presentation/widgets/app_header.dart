import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// The title band at the top of the input screen.
class AppHeader extends StatelessWidget {
  const AppHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.headerHeight,
      width: double.infinity,
      color: AppColors.surface,
      alignment: Alignment.center,
      child: Text(title, style: AppTextStyles.header),
    );
  }
}
