import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import 'height_slider.dart';
import 'labeled_value.dart';
import 'section_card.dart';

/// The height panel: label, unit and slider.
class HeightCard extends StatelessWidget {
  const HeightCard({super.key, required this.heightCm, required this.onChanged});

  final double heightCm;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      height: AppDimensions.heightCardHeight,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const LabeledValue(label: 'HEIGHT', unit: 'CM'),
          HeightSlider(value: heightCm, onChanged: onChanged),
        ],
      ),
    );
  }
}
