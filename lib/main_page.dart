import 'package:bmicalculator/bmi.dart';
import 'package:bmicalculator/history_chart.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int height = 150;
  int weight = 70;
  late double bmi;
  late String bmiCategory;
  bool imperial = false;
  final List<double> history = []; // Kept while the app is open.
  static const int historyLength = 10;
  Color selectedGenderColor = Colors.transparent; // For gender selection

  @override
  void initState() {
    super.initState();
    calculateBMI(); // The first screen must match the starting height and weight.
  }

  // BMI calculator function
  void calculateBMI() {
    bmi = bmiFor(heightCm: height, weightKg: weight);
    bmiCategory = categoryFor(bmi);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            color: Colors.white, // Background color
            child: Column(
              children: [
                // Gender Selection Row
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedGenderColor = Colors.blue; // Male selected
                          });
                        },
                        child: Column(
                          children: [
                            Icon(
                              Icons.male,
                              size: 120,
                              color: selectedGenderColor == Colors.blue
                                  ? Colors.blue
                                  : Colors.black,
                            ),
                            Text("Male", style: TextStyle(fontSize: 18)),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(), // Takes maximum available space
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedGenderColor = Colors.pink; // Female selected
                          });
                        },
                        child: Column(
                          children: [
                            Icon(
                              Icons.female,
                              size: 120,
                              color: selectedGenderColor == Colors.pink
                                  ? Colors.pink
                                  : Colors.black,
                            ),
                            Text("Female", style: TextStyle(fontSize: 18)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Metric')),
                    ButtonSegment(value: true, label: Text('Imperial')),
                  ],
                  selected: {imperial},
                  onSelectionChanged: (choice) =>
                      setState(() => imperial = choice.first),
                ),
                const SizedBox(height: 16), // Add spacing between the rows
                // Height and Weight Adjustment Row
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          const Text(
                            "Height",
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.lightBlue[50],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              heightLabel(height, imperial: imperial),
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blue),
                            ),
                          ),
                          // Buttons for height adjustment
                          Row(
                            children: [
                              FloatingActionButton(
                                onPressed: () {
                                  setState(() {
                                    if (height > 50) {
                                      height--;
                                      calculateBMI(); // Recalculate BMI
                                    }
                                  });
                                },
                                child: const Icon(
                                  Icons.remove, // Icon for decreasing
                                  size: 20,
                                  color: Colors.white,
                                ),
                                backgroundColor: Colors.blue,
                              ),
                              const SizedBox(width: 10), // Add spacing
                              FloatingActionButton(
                                onPressed: () {
                                  setState(() {
                                    if (height < 250) {
                                      height++;
                                      calculateBMI(); // Recalculate BMI
                                    }
                                  });
                                },
                                child: const Icon(
                                  Icons.add, // Icon for increasing
                                  size: 20,
                                  color: Colors.white,
                                ),
                                backgroundColor: Colors.red,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(), // Takes maximum available space
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          const Text(
                            "Weight",
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.orange[50],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              weightLabel(weight, imperial: imperial),
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red),
                            ),
                          ),
                          // Buttons for weight adjustment
                          Row(
                            children: [
                              FloatingActionButton(
                                onPressed: () {
                                  setState(() {
                                    if (weight > 30) {
                                      weight--;
                                      calculateBMI(); // Recalculate BMI
                                    }
                                  });
                                },
                                child: const Icon(
                                  Icons.remove, // Icon for decreasing
                                  size: 20,
                                  color: Colors.white,
                                ),
                                backgroundColor: Colors.blue,
                              ),
                              const SizedBox(width: 10), // Add spacing
                              FloatingActionButton(
                                onPressed: () {
                                  setState(() {
                                    if (weight < 300) {
                                      weight++;
                                      calculateBMI(); // Recalculate BMI
                                    }
                                  });
                                },
                                child: const Icon(
                                  Icons.add, // Icon for increasing
                                  size: 20,
                                  color: Colors.white,
                                ),
                                backgroundColor: Colors.red,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Slider(
                  key: const Key('height-slider'),
                  min: 50,
                  max: 250,
                  value: height.toDouble(),
                  semanticFormatterCallback: (v) => 'Height ${heightLabel(v.round(), imperial: imperial)}',
                  onChanged: (v) => setState(() {
                    height = v.round();
                    calculateBMI();
                  }),
                ),
                const Text('Slide to set height'),
                Slider(
                  key: const Key('weight-slider'),
                  min: 30,
                  max: 300,
                  value: weight.toDouble(),
                  semanticFormatterCallback: (v) => 'Weight ${weightLabel(v.round(), imperial: imperial)}',
                  onChanged: (v) => setState(() {
                    weight = v.round();
                    calculateBMI();
                  }),
                ),
                const Text('Slide to set weight'),
                const SizedBox(height: 24),
                Column(
                  children: [
                    const Text(
                      "BMI",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        bmi.toStringAsFixed(2), // Display BMI dynamically
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      bmiCategory, // Display BMI category dynamically
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'BMI is a screening measure, not a diagnosis.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(() {
                        history.add(bmi);
                        if (history.length > historyLength) history.removeAt(0);
                      }),
                      child: const Text('Save result'),
                    ),
                    const SizedBox(height: 12),
                    HistoryChart(values: history),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
