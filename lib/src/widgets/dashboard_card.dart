import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/theme.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard(
      {super.key,
      required this.title,
      required this.amount,
      required this.date,
      required this.monthlyTarget,
      required this.monthlyReached});

  final String title;
  final DateTime date;
  final double amount, monthlyReached, monthlyTarget;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          width: isWideScreen(context) ? 200 : screenWidth(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Last Update ${formattedDate(date)}",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                "Today's $title",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text("$amount Taka"),
              Text("Monthly $title Target",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
              //Progress Bar
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: monthlyReached / monthlyTarget,
                color: textColor,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              )
            ],
          ),
        ),
      ),
    );
  }
}
