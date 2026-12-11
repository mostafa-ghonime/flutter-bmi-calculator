import 'package:flutter/material.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/theme/app_colors.dart';
import '../state/bmi_controller.dart';
import 'bmi_result_page.dart';
import 'widgets/app_header.dart';
import 'widgets/gender_selector.dart';
import 'widgets/height_card.dart';
import 'widgets/measurement_card.dart';
import 'widgets/primary_button.dart';

/// Screen 1 of the design: pick a body model, set height, weight and age.
class BmiInputPage extends StatefulWidget {
  const BmiInputPage({super.key});

  @override
  State<BmiInputPage> createState() => _BmiInputPageState();
}

class _BmiInputPageState extends State<BmiInputPage> {
  final BmiController _controller = BmiController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _calculate() {
    Navigator.of(context).push(BmiResultPage.route(_controller.result));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(title: 'BMI calculator'),
            Expanded(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) => LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.screenPadding,
                      vertical: AppDimensions.sectionGap,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight:
                            constraints.maxHeight - AppDimensions.sectionGap * 2,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GenderSelector(
                            selected: _controller.gender,
                            onSelected: _controller.selectGender,
                          ),
                          HeightCard(
                            heightCm: _controller.heightCm,
                            onChanged: _controller.setHeight,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: MeasurementCard(
                                  label: 'WEIGHT',
                                  value: _controller.weightKg,
                                  onIncrease: _controller.increaseWeight,
                                  onDecrease: _controller.decreaseWeight,
                                  increaseLabel: 'Increase weight',
                                  decreaseLabel: 'Decrease weight',
                                  canIncrease: _controller.canIncreaseWeight,
                                  canDecrease: _controller.canDecreaseWeight,
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: MeasurementCard(
                                  label: 'AGE',
                                  value: _controller.age,
                                  onIncrease: _controller.increaseAge,
                                  onDecrease: _controller.decreaseAge,
                                  increaseLabel: 'Increase age',
                                  decreaseLabel: 'Decrease age',
                                  canIncrease: _controller.canIncreaseAge,
                                  canDecrease: _controller.canDecreaseAge,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            PrimaryButton(label: 'CALCULATE', onPressed: _calculate),
          ],
        ),
      ),
    );
  }
}
