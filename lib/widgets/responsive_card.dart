import 'package:flutter/material.dart';
import 'package:flow/helpers/responsiveness.dart';

class ResponsiveCard extends StatelessWidget {
  const ResponsiveCard({
    super.key,
    required this.child,
    this.backgroundColor = Colors.white,
  });

  final Widget child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return isWideScreen(context)
        ? Center(
            child: Card(
              color: backgroundColor,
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
