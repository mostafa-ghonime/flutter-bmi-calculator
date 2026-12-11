/// Input ranges the app accepts, with the values a new session starts on.
abstract final class BmiLimits {
  static const double minHeightCm = 100;
  static const double maxHeightCm = 250;
  static const int minWeightKg = 10;
  static const int maxWeightKg = 200;
  static const int minAge = 2;
  static const int maxAge = 120;

  static const double defaultHeightCm = 170;
  static const int defaultWeightKg = 60;
  static const int defaultAge = 20;
}
