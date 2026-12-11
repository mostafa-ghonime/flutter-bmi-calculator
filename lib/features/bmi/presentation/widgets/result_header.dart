import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// The result screen title with the back control the design places under it.
class ResultHeader extends StatelessWidget {
  const ResultHeader({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Your Result:', style: AppTextStyles.screenTitle),
        const SizedBox(height: 8),
        IconButton(
          onPressed: onBack,
          tooltip: 'Back',
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 40, height: 40),
          alignment: Alignment.centerLeft,
          icon: const Icon(
            Icons.chevron_left,
            size: 32,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
