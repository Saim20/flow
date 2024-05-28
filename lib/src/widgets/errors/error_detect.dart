
import 'package:flutter/material.dart';
import 'package:third_eye/src/theme.dart';
//TODO fully hardcoded, change later

class ErrorDetector extends StatelessWidget {
  const ErrorDetector({super.key});

  @override
  Widget build(BuildContext context) {
    return  Card(
      child: Padding(padding: const EdgeInsets.all(20),
        child: Column(
          children:  [
            ListTile(
              leading: const Icon(Icons.error),
              title: Text("The 'Todays Sales' data are missing for the selected date. ",
              style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
              subtitle: const Text("Entry > Daily Input > Today's Input > Input Data"),
            ),
            ListTile(
              leading: const Icon(Icons.error),
              title: Text("The Inventory data doesn't match ",
              style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
              subtitle: const Text("Entry > Data Table > Inventory data"),
            ),
          ]
        )
        ),
    );
  }
}