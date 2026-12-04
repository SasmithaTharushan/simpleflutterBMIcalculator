import 'package:bmicalculator/bmi.dart';
import 'package:bmicalculator/main_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calculates BMI from centimetres and kilograms', () {
    expect(bmiFor(heightCm: 200, weightKg: 80), 20);
  });

  test('zero height does not divide by zero', () {
    expect(bmiFor(heightCm: 0, weightKg: 80), 0);
  });

  test('shows metric or imperial labels', () {
    expect(heightLabel(170, imperial: false), '170 cm');
    expect(heightLabel(170, imperial: true), "5' 7\"");
    expect(weightLabel(70, imperial: true), '154 lb');
  });

  testWidgets('starts with a result that matches the inputs', (tester) async {
    tester.view.physicalSize = const Size(500, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: MainPage()));
    expect(find.text('31.11'), findsOneWidget);
    expect(find.text('Obesity'), findsOneWidget);
    await tester.tap(find.text('Imperial'));
    await tester.pump();
    expect(find.text('154 lb'), findsOneWidget);
  });

  test('category boundaries have no gaps', () {
    expect(categoryFor(18.4), 'Underweight');
    expect(categoryFor(18.5), 'Normal weight');
    expect(categoryFor(24.95), 'Normal weight');
    expect(categoryFor(25), 'Overweight');
    expect(categoryFor(29.95), 'Overweight');
    expect(categoryFor(30), 'Obesity');
  });

  testWidgets('saves results into the history', (tester) async {
    tester.view.physicalSize = const Size(500, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: MainPage()));
    expect(find.text('Save a result to start your history.'), findsOneWidget);
    await tester.tap(find.text('Save result'));
    await tester.pump();
    expect(find.text('31.1'), findsOneWidget);
    expect(find.byType(Slider), findsNWidgets(2));
  });
}
