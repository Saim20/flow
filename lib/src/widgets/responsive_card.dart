import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';

class ResponsiveCard extends StatelessWidget {
  const ResponsiveCard({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return isWideScreen(context)
        ? Center(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(40.0),
                child: SizedBox(
                  width: screenWidth(context) * 6 / 20,
                  child: child,
                ),
              ),
            ),
          )
        : child;
  }
}
