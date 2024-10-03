import 'package:flow/helpers/responsiveness.dart';
import 'package:flutter/material.dart';

class ErrorComponent extends StatelessWidget {
  const ErrorComponent({
    super.key,
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    bool wideScreen = isWideScreen(context);
    var children = [
      Icon(
        icon,
        size: 40,
      ),
      if (wideScreen) const SizedBox(width: 20),
      if (!wideScreen) const SizedBox(height: 20),
      Text(
        text,
        style: TextStyle(
          fontSize: 20,
        ),
      ),
    ];
    if (wideScreen) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: children,
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }
}
