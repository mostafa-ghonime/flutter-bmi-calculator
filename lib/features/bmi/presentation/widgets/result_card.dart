import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../domain/bmi_result.dart';
import 'section_card.dart';

/// The big panel on the result screen: category, value, description.
class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.result});

  final BmiResult result;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        children: [
          Text(
            result.category.label,
            style: AppTextStyles.resultCategory
                .copyWith(color: result.category.color),
          ),
          const Spacer(flex: 2),
          Text(result.formattedValue, style: AppTextStyles.resultValue),
          const Spacer(flex: 3),
          Text(
            result.category.description,
            textAlign: TextAlign.center,
            style: AppTextStyles.resultDescription,
          ),
        ],
      ),
    );
  }
}
