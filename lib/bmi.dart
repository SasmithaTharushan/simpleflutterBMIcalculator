/// BMI = weight (kg) divided by height (m) squared.
double bmiFor({required int heightCm, required int weightKg}) {
  if (heightCm <= 0) return 0;
  final metres = heightCm / 100;
  return weightKg / (metres * metres);
}

/// WHO adult categories, with no gaps between the ranges.
String categoryFor(double bmi) {
  if (bmi < 18.5) return 'Underweight';
  if (bmi < 25) return 'Normal weight';
  if (bmi < 30) return 'Overweight';
  return 'Obesity';
}
