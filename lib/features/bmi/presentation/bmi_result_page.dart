import 'package:flutter/material.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/bmi_result.dart';
import 'widgets/primary_button.dart';
import 'widgets/result_card.dart';
import 'widgets/result_header.dart';

/// Screen 2 of the design: the reading and the band it falls in.
class BmiResultPage extends StatelessWidget {
  const BmiResultPage({super.key, required this.result});

  final BmiResult result;

  /// Fades and lifts the screen in over the input screen.
  static Route<void> route(BmiResult result) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (context, animation, secondaryAnimation) =>
          BmiResultPage(result: result),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved =
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimensions.screenPadding,
                AppDimensions.sectionGap,
                AppDimensions.screenPadding,
                0,
              ),
              child: ResultHeader(onBack: () => Navigator.of(context).pop()),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenPadding,
                  vertical: AppDimensions.sectionGap,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppDimensions.resultCardMaxWidth,
                    ),
                    child: ResultCard(result: result),
                  ),
                ),
              ),
            ),
            PrimaryButton(
              label: 'RE-CALCULATE',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
