import 'package:flutter/material.dart';

ButtonStyle? customElevatedButtonTheme = ButtonStyle(
  backgroundColor: const MaterialStatePropertyAll(
    Color.fromARGB(255, 0x19, 0x2d, 0x46),
  ),
  foregroundColor: const MaterialStatePropertyAll(Colors.white),
  shape: MaterialStatePropertyAll(RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  )),
);
