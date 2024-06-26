import 'package:flutter/material.dart';

ButtonStyle customElevatedButtonTheme = ButtonStyle(
  backgroundColor: const WidgetStatePropertyAll(
    Color.fromARGB(255, 25, 45, 70),
  ),
  foregroundColor: const WidgetStatePropertyAll(Colors.white),
  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  )),
);
