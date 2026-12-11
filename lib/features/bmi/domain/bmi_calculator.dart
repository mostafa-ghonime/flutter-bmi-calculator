import 'bmi_result.dart';

/// BMI = weight in kilograms / height in metres squared.
abstract final class BmiCalculator {
  static BmiResult calculate({required double heightCm, required int weightKg}) {
    final heightM = heightCm / 100;
    return BmiResult(weightKg / (heightM * heightM));
  }
}
