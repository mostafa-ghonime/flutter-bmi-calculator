import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'section_card.dart';
import 'stepper_row.dart';

/// A weight or age panel: label, value and its stepper.
class MeasurementCard extends StatelessWidget {
  const MeasurementCard({
    super.key,
    required this.label,
    required this.value,
    required this.onIncrease,
    required this.onDecrease,
    required this.increaseLabel,
    required this.decreaseLabel,
    this.canIncrease = true,
    this.canDecrease = true,
  });

  final String label;
  final int value;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final String increaseLabel;
  final String decreaseLabel;
  final bool canIncrease;
  final bool canDecrease;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      height: AppDimensions.measurementCardHeight,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.cardLabel),
          Text('$value', style: AppTextStyles.cardValue),
          StepperRow(
            onIncrease: onIncrease,
            onDecrease: onDecrease,
            increaseLabel: increaseLabel,
            decreaseLabel: decreaseLabel,
            canIncrease: canIncrease,
            canDecrease: canDecrease,
          ),
        ],
      ),
    );
  }
}
