import 'package:flutter/material.dart';

import 'round_icon_button.dart';

/// The minus / plus pair under a weight or age value.
class StepperRow extends StatelessWidget {
  const StepperRow({
    super.key,
    required this.onIncrease,
    required this.onDecrease,
    required this.increaseLabel,
    required this.decreaseLabel,
    this.canIncrease = true,
    this.canDecrease = true,
  });

  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final String increaseLabel;
  final String decreaseLabel;
  final bool canIncrease;
  final bool canDecrease;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RoundIconButton(
          icon: Icons.remove,
          semanticLabel: decreaseLabel,
          onPressed: canDecrease ? onDecrease : null,
        ),
        const SizedBox(width: 14),
        RoundIconButton(
          icon: Icons.add,
          semanticLabel: increaseLabel,
          onPressed: canIncrease ? onIncrease : null,
        ),
      ],
    );
  }
}
