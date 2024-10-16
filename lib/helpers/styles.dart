import 'package:flutter/material.dart';
import 'package:flow/constants/theme.dart';

ButtonStyle customElevatedButtonStyle = ButtonStyle(
  backgroundColor: const WidgetStatePropertyAll(blue7),
  foregroundColor: const WidgetStatePropertyAll(Colors.white),
  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  )),
);

ButtonStyle defaultElevatedButtonStyle = ButtonStyle(
  minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
  backgroundColor: WidgetStateProperty.all(buttonColor),
  foregroundColor: const WidgetStatePropertyAll(blue7),
);

ButtonStyle defaultBlueElevatedButtonStyle = ButtonStyle(
  minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
  backgroundColor: WidgetStateProperty.all(blue7),
  foregroundColor: const WidgetStatePropertyAll(Colors.white),
);

const double defaultPadding = 20;
const double defaultPadding10 = 10;
