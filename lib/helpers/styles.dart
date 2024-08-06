import 'package:flutter/material.dart';
import 'package:third_eye/data/theme.dart';

ButtonStyle customElevatedButtonStyle = ButtonStyle(
  backgroundColor: const WidgetStatePropertyAll(darkBlue),
  foregroundColor: const WidgetStatePropertyAll(Colors.white),
  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  )),
);

ButtonStyle defaultElevatedButtonStyle = ButtonStyle(
  minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
  backgroundColor: WidgetStateProperty.all(buttonColor),
  foregroundColor: const WidgetStatePropertyAll(textColor),
);

ButtonStyle defaultBlueElevatedButtonStyle = ButtonStyle(
  minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
  backgroundColor: WidgetStateProperty.all(darkBlue),
  foregroundColor: const WidgetStatePropertyAll(Colors.white),
);

const double defaultPadding = 20;
const double defaultPadding10 = 10;

const TextStyle defaultHeadingStyle = TextStyle(
  fontSize: 20,
  color: Colors.black,
  fontWeight: FontWeight.bold,
);

const TextStyle blueHeadingStyle = TextStyle(
  fontSize: 20,
  color: textColor,
  fontWeight: FontWeight.bold,
);

const TextStyle boldTextStyle = TextStyle(
  fontSize: 18,
  color: Colors.black,
  fontWeight: FontWeight.bold,
);
