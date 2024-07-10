import 'package:flutter/material.dart';
import 'package:third_eye/src/theme.dart';

ButtonStyle customElevatedButtonStyle = ButtonStyle(
  backgroundColor: WidgetStatePropertyAll(darkBlue),
  foregroundColor: const WidgetStatePropertyAll(Colors.white),
  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  )),
);

ButtonStyle defaultElevatedButtonStyle = ButtonStyle(
  minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
  backgroundColor: WidgetStateProperty.all(buttonColor),
  foregroundColor: WidgetStatePropertyAll(textColor),
);

ButtonStyle defaultBlueElevatedButtonStyle = ButtonStyle(
  minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
  backgroundColor: WidgetStateProperty.all(darkBlue),
  foregroundColor: const WidgetStatePropertyAll(Colors.white),
);

double defaultPadding30 = 30;
double defaultPadding10 = 10;

TextStyle defaultHeadingStyle = const TextStyle(
  fontSize: 25,
  color: Colors.black,
  fontWeight: FontWeight.bold,
);

TextStyle blueHeadingStyle = TextStyle(
  fontSize: 25,
  color: textColor,
  fontWeight: FontWeight.bold,
);

TextStyle boldTextStyle = const TextStyle(
  fontSize: 18,
  color: Colors.black,
  fontWeight: FontWeight.bold,
);
