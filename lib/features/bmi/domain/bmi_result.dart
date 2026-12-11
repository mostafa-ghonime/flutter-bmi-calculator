import 'bmi_category.dart';

/// One calculated reading: the number and the band it falls in.
class BmiResult {
  const BmiResult(this.value);

  final double value;

  BmiCategory get category => BmiCategory.fromBmi(value);

  /// The value as the result screen prints it, e.g. `19.5`.
  String get formattedValue => value.toStringAsFixed(1);
}
