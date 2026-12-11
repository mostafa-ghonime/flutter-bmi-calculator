import 'package:flutter/material.dart';

import '../../../../core/constants/bmi_limits.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// The height slider with the value carried in a red pill above the thumb.
class HeightSlider extends StatelessWidget {
  const HeightSlider({super.key, required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  static const double _thumbRadius = 9;
  static const double _pillWidth = 46;
  static const double _pillHeight = 28;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fraction = (value - BmiLimits.minHeightCm) /
            (BmiLimits.maxHeightCm - BmiLimits.minHeightCm);
        final trackWidth = constraints.maxWidth - _thumbRadius * 2;
        final thumbCenter = _thumbRadius + fraction * trackWidth;
        final pillLeft = (thumbCenter - _pillWidth / 2)
            .clamp(0.0, constraints.maxWidth - _pillWidth);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: _pillHeight + 8,
              child: Stack(
                children: [
                  Positioned(
                    left: pillLeft,
                    top: 0,
                    child: _ValuePill(value: value.round()),
                  ),
                ],
              ),
            ),
            Slider(
              value: value,
              min: BmiLimits.minHeightCm,
              max: BmiLimits.maxHeightCm,
              divisions:
                  (BmiLimits.maxHeightCm - BmiLimits.minHeightCm).round(),
              onChanged: onChanged,
              semanticFormatterCallback: (value) =>
                  '${value.round()} centimetres',
            ),
          ],
        );
      },
    );
  }
}

class _ValuePill extends StatelessWidget {
  const _ValuePill({required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: HeightSlider._pillWidth,
          height: HeightSlider._pillHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(HeightSlider._pillHeight / 2),
          ),
          child: Text('$value', style: AppTextStyles.sliderValue),
        ),
        CustomPaint(
          size: const Size(12, 7),
          painter: _PillPointerPainter(),
        ),
      ],
    );
  }
}

class _PillPointerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.accent;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _PillPointerPainter oldDelegate) => false;
}
