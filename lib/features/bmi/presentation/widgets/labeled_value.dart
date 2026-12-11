import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

/// A card label with an optional unit set beside it in a smaller size.
class LabeledValue extends StatelessWidget {
  const LabeledValue({super.key, required this.label, this.unit});

  final String label;
  final String? unit;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label, style: AppTextStyles.cardLabel),
        if (unit != null) ...[
          const SizedBox(width: 2),
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(unit!, style: AppTextStyles.unit),
          ),
        ],
      ],
    );
  }
}
