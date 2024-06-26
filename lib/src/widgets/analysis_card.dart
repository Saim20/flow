import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/theme.dart';

enum AnalysisIndicatorType { good, bad, medium }

class AnalysisCard extends StatelessWidget {
  const AnalysisCard({
    super.key,
    required this.title,
    required this.value,
    required this.type,
    required this.dateTime,
  });
  final String title;
  final String value;
  final DateTime dateTime;
  final AnalysisIndicatorType type;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SizedBox(
            width: 200,
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                "$title Ratio",
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              if (type == AnalysisIndicatorType.good)
                const Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 10),
                    Text("Good",
                        style: TextStyle(
                            color: Colors.green, fontWeight: FontWeight.bold))
                  ],
                ),
              if (type == AnalysisIndicatorType.bad)
                const Row(
                  children: [
                    Icon(Icons.cancel, color: Colors.red),
                    SizedBox(width: 10),
                    Text("Bad",
                        style: TextStyle(
                            color: Colors.red, fontWeight: FontWeight.bold))
                  ],
                ),
              if (type == AnalysisIndicatorType.medium)
                Row(
                  children: [
                    Icon(Icons.do_not_disturb_on,
                        color: Colors.yellow.shade800),
                    const SizedBox(width: 10),
                    Text("Medium",
                        style: TextStyle(
                            color: Colors.yellow.shade800,
                            fontWeight: FontWeight.bold))
                  ],
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Last Updated: ${dateTimeToMMMMYYYY(dateTime)}",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ]),
          )),
    );
  }
}
