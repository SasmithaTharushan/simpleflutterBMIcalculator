import 'package:flutter/material.dart';

/// Saved results as bars, oldest on the left. Each bar is labelled so the
/// values do not depend on reading heights or colours.
class HistoryChart extends StatelessWidget {
  const HistoryChart({super.key, required this.values});

  final List<double> values;

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return const Text('Save a result to start your history.');
    }
    final highest = values.reduce((a, b) => a > b ? a : b);
    return SizedBox(
      height: 130,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final value in values)
            Expanded(
              child: Semantics(
                label: 'BMI ${value.toStringAsFixed(1)}',
                excludeSemantics: true,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FittedBox(child: Text(value.toStringAsFixed(1))),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: highest > 0 ? 100 * value / highest : 0,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
