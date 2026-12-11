import 'package:flutter/foundation.dart';

import '../../../core/constants/bmi_limits.dart';
import '../domain/bmi_calculator.dart';
import '../domain/bmi_result.dart';
import '../domain/gender.dart';

/// Holds the four inputs the calculator needs and the result they produce.
///
/// The screen listens to this object, so the widgets stay stateless and the
/// rules about what can change live in one place.
class BmiController extends ChangeNotifier {
  BmiController({
    Gender gender = Gender.male,
    double heightCm = BmiLimits.defaultHeightCm,
    int weightKg = BmiLimits.defaultWeightKg,
    int age = BmiLimits.defaultAge,
  })  : _gender = gender,
        _heightCm = heightCm,
        _weightKg = weightKg,
        _age = age;

  Gender _gender;
  double _heightCm;
  int _weightKg;
  int _age;

  Gender get gender => _gender;
  double get heightCm => _heightCm;
  int get weightKg => _weightKg;
  int get age => _age;

  bool get canDecreaseWeight => _weightKg > BmiLimits.minWeightKg;
  bool get canIncreaseWeight => _weightKg < BmiLimits.maxWeightKg;
  bool get canDecreaseAge => _age > BmiLimits.minAge;
  bool get canIncreaseAge => _age < BmiLimits.maxAge;

  BmiResult get result =>
      BmiCalculator.calculate(heightCm: _heightCm, weightKg: _weightKg);

  void selectGender(Gender gender) {
    if (gender == _gender) return;
    _gender = gender;
    notifyListeners();
  }

  void setHeight(double heightCm) {
    final clamped = heightCm.clamp(BmiLimits.minHeightCm, BmiLimits.maxHeightCm);
    if (clamped == _heightCm) return;
    _heightCm = clamped;
    notifyListeners();
  }

  void decreaseWeight() => _changeWeight(-1);
  void increaseWeight() => _changeWeight(1);
  void decreaseAge() => _changeAge(-1);
  void increaseAge() => _changeAge(1);

  void _changeWeight(int delta) {
    final next = (_weightKg + delta).clamp(BmiLimits.minWeightKg, BmiLimits.maxWeightKg);
    if (next == _weightKg) return;
    _weightKg = next;
    notifyListeners();
  }

  void _changeAge(int delta) {
    final next = (_age + delta).clamp(BmiLimits.minAge, BmiLimits.maxAge);
    if (next == _age) return;
    _age = next;
    notifyListeners();
  }
}
