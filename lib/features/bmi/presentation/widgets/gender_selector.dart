import 'package:flutter/material.dart';

import '../../domain/gender.dart';
import 'gender_card.dart';

/// The female / male pair.
class GenderSelector extends StatelessWidget {
  const GenderSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final Gender selected;
  final ValueChanged<Gender> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final gender in Gender.values) ...[
          if (gender != Gender.values.first) const SizedBox(width: 48),
          Expanded(
            child: GenderCard(
              gender: gender,
              isSelected: gender == selected,
              onTap: () => onSelected(gender),
            ),
          ),
        ],
      ],
    );
  }
}
