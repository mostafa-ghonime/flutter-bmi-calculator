import 'package:bmi_calculator/features/bmi/domain/bmi_calculator.dart';
import 'package:bmi_calculator/features/bmi/domain/bmi_category.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BmiCalculator', () {
    test('divides weight by height in metres squared', () {
      final result = BmiCalculator.calculate(heightCm: 180, weightKg: 81);

      expect(result.value, closeTo(25, 0.001));
    });

    test('handles a decimal height', () {
      final result = BmiCalculator.calculate(heightCm: 172.5, weightKg: 68);

      expect(result.value, closeTo(22.85, 0.01));
    });

    test('formats the value to one decimal', () {
      final result = BmiCalculator.calculate(heightCm: 170, weightKg: 60);

      expect(result.formattedValue, '20.8');
    });
  });

  group('BmiCategory', () {
    test('puts each value in the right WHO band', () {
      expect(BmiCategory.fromBmi(18.4), BmiCategory.underweight);
      expect(BmiCategory.fromBmi(18.5), BmiCategory.normal);
      expect(BmiCategory.fromBmi(24.9), BmiCategory.normal);
      expect(BmiCategory.fromBmi(25), BmiCategory.overweight);
      expect(BmiCategory.fromBmi(29.9), BmiCategory.overweight);
      expect(BmiCategory.fromBmi(30), BmiCategory.obese);
    });
  });
}
