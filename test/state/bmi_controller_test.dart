import 'package:bmi_calculator/core/constants/bmi_limits.dart';
import 'package:bmi_calculator/features/bmi/domain/gender.dart';
import 'package:bmi_calculator/features/bmi/state/bmi_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BmiController', () {
    test('starts on the documented defaults', () {
      final controller = BmiController();
      addTearDown(controller.dispose);

      expect(controller.gender, Gender.male);
      expect(controller.heightCm, BmiLimits.defaultHeightCm);
      expect(controller.weightKg, BmiLimits.defaultWeightKg);
      expect(controller.age, BmiLimits.defaultAge);
    });

    test('notifies listeners when an input changes', () {
      final controller = BmiController();
      addTearDown(controller.dispose);
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.selectGender(Gender.female);
      controller.setHeight(181);
      controller.increaseWeight();
      controller.decreaseAge();

      expect(notifications, 4);
      expect(controller.gender, Gender.female);
      expect(controller.heightCm, 181);
      expect(controller.weightKg, BmiLimits.defaultWeightKg + 1);
      expect(controller.age, BmiLimits.defaultAge - 1);
    });

    test('does not notify when nothing actually changes', () {
      final controller = BmiController();
      addTearDown(controller.dispose);
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.selectGender(Gender.male);
      controller.setHeight(BmiLimits.defaultHeightCm);

      expect(notifications, 0);
    });

    test('stays inside the accepted ranges', () {
      final controller = BmiController(heightCm: 250, weightKg: 200, age: 120);
      addTearDown(controller.dispose);

      controller.setHeight(400);
      controller.increaseWeight();
      controller.increaseAge();

      expect(controller.heightCm, BmiLimits.maxHeightCm);
      expect(controller.weightKg, BmiLimits.maxWeightKg);
      expect(controller.age, BmiLimits.maxAge);
      expect(controller.canIncreaseWeight, isFalse);
      expect(controller.canIncreaseAge, isFalse);
    });

    test('produces the reading the result screen shows', () {
      final controller = BmiController(heightCm: 180, weightKg: 81);
      addTearDown(controller.dispose);

      expect(controller.result.formattedValue, '25.0');
    });
  });
}
