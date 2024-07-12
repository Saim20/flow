import 'package:flutter/material.dart';

Color fromHex(String hex) {
  hex = hex.replaceAll('#', '');
  if (hex.length == 6) {
    hex = 'FF$hex';
  }
  return Color(int.parse(hex, radix: 16));
}

String toHex(Color color) {
  return color.value.toRadixString(16).substring(2);
}