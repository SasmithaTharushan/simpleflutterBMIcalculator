import 'package:bmicalculator/bmi.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calculates BMI from centimetres and kilograms', () {
    expect(bmiFor(heightCm: 200, weightKg: 80), 20);
  });

  test('zero height does not divide by zero', () {
    expect(bmiFor(heightCm: 0, weightKg: 80), 0);
  });

  test('category boundaries have no gaps', () {
    expect(categoryFor(18.4), 'Underweight');
    expect(categoryFor(18.5), 'Normal weight');
    expect(categoryFor(24.95), 'Normal weight');
    expect(categoryFor(25), 'Overweight');
    expect(categoryFor(29.95), 'Overweight');
    expect(categoryFor(30), 'Obesity');
  });
}
