import 'package:flutter/material.dart';

ButtonStyle? customElevatedButtonTheme = ButtonStyle(
  backgroundColor: const MaterialStatePropertyAll(
    Color.fromARGB(255, 25, 45, 70),
  ),
  foregroundColor: const MaterialStatePropertyAll(Colors.white),
  shape: MaterialStatePropertyAll(RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  )),
);
