import 'package:flutter/material.dart';
import 'package:third_eye/src/theme.dart';

ButtonStyle customElevatedButtonStyle = ButtonStyle(
  backgroundColor: const WidgetStatePropertyAll(
    Color.fromARGB(255, 25, 45, 70),
  ),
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

double defaultPadding30 =30;
double defaultPadding10 =10;