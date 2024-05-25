import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/helpers/number_formatter.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard(
      {super.key,
      required this.targetText,
      required this.title,
      required this.amount,
      required this.date,
      required this.monthlyTarget,
      required this.monthlyReached});

  final String title, targetText;
  final DateTime date;
  final double amount, monthlyReached, monthlyTarget;

  @override
  Widget build(BuildContext context) {
    const highlightedNumberStyle = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SizedBox(
          width: 280,
          height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Today's $title",
                style: const TextStyle(fontSize: 18),
              ),
              Text(
                numberWithCommas(amount),
                style: highlightedNumberStyle,
              ),
              Text(
                "Monthly $title Target",
                style: const TextStyle(fontSize: 18),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    numberWithCommas(monthlyReached),
                    style: highlightedNumberStyle,
                  ),
                  Text(
                    ' / ${numberWithCommas(monthlyTarget)}',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              //Progress Bar
              LinearProgressIndicator(
                value: monthlyReached / monthlyTarget,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Last Updated: ${dateTimeToFormattedString(date)}",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
