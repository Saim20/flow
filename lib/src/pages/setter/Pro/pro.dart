import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:third_eye/src/theme.dart';

class ProView extends StatelessWidget {
  const ProView({super.key});
  static const String routeName = '/pro';

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
            child: Padding(
          padding: const EdgeInsets.all(40),
          child: Image.asset(
            'assets/images/pro_bg.png',
            fit: BoxFit.cover,
          ),
        )),
        Center(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: gradientColors),
              borderRadius: BorderRadius.circular(20),
            ),
            width: 300,
            height: 200,
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Premium Feature!",
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    SizedBox(height: 20),
                    Text(
                        "Please subscribe to the Analytics Plan to avail this feature!",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
