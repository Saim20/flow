import 'package:flutter/material.dart';

double screenWidth(BuildContext context) {
  return MediaQuery.of(context).size.width;
}

double screenHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

bool isDarkMode(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark;
}

bool isWideScreen(BuildContext context) {
  return MediaQuery.of(context).size.width > 1000;
}

bool isWideScreenV2(BuildContext context) {
  return MediaQuery.of(context).size.width > 1400;
}
