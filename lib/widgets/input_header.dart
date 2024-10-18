import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flutter/material.dart';

class InputHeader extends StatelessWidget {
  const InputHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: defaultPadding),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          fontFamily: 'Inter',
          color: blue6,
        ),
      ),
    );
  }
}
