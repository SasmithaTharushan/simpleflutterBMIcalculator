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

/// Height for display, for example `170 cm` or `5' 7"`.
String heightLabel(int heightCm, {required bool imperial}) {
  if (!imperial) return '$heightCm cm';
  final inches = (heightCm / 2.54).round();
  return "${inches ~/ 12}' ${inches % 12}\"";
}

/// Weight for display, for example `70 kg` or `154 lb`.
String weightLabel(int weightKg, {required bool imperial}) =>
    imperial ? '${(weightKg * 2.20462).round()} lb' : '$weightKg kg';
