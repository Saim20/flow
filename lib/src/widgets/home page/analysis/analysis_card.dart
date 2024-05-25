import 'package:flutter/material.dart';
import 'package:third_eye/src/theme.dart';

enum AnalysisIndicatorType { good, bad, medium }

class AnalysisCard extends StatelessWidget {
  const AnalysisCard({
    super.key,
    required this.title,
    required this.value,
    required this.type,
  });
  final String title;
  final double value;
  final AnalysisIndicatorType type;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SizedBox(
            width: 200,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("$title Ratio", style:  TextStyle(color: textColor)),
              const SizedBox(height: 10),
              Text("${value.toStringAsFixed(2)}%", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              if (type == AnalysisIndicatorType.good)
                const Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 10),
                    Text("Good", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))
                  ],
                ),
              if (type == AnalysisIndicatorType.bad)
                const Row(
                  children: [
                    Icon(Icons.cancel, color: Colors.red),
                    SizedBox(width: 10),
                    Text("Bad", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))
                  ],
                ),
              if (type == AnalysisIndicatorType.medium)
                 Row(
                  children: [
                    Icon(Icons.do_not_disturb_on, color: Colors.yellow.shade700),
                    const SizedBox(width: 10),
                    Text("Medium", style: TextStyle(color: Colors.yellow.shade700, fontWeight: FontWeight.bold))
                  ],
                ),
            ]),
          )),
    );
  }
}
