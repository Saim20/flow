import 'package:flutter/material.dart';

double screenWidth(BuildContext context) {
  return MediaQuery.sizeOf(context).width;
}

double screenHeight(BuildContext context) {
  return MediaQuery.sizeOf(context).height;
}

bool isDarkMode(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark;
}

bool isWideScreen(BuildContext context) {
  return MediaQuery.sizeOf(context).width > 1000;
}

bool isWideScreenV2(BuildContext context) {
  return MediaQuery.sizeOf(context).width > 1400;
}
