import 'package:flutter/material.dart';

//Color colorSchemeSeed = const Color.fromARGB(255, 0xFF, 0xC7, 0x00);
const Color darkBlue = Color.fromARGB(255, 25, 45, 70);
const Color colorSchemeSeed = Colors.blue;
const Color buttonColor = Color.fromARGB(255, 0xFF, 0xC7, 0x00);
const Color textButtonColor = Color.fromARGB(255, 0xff, 0xab, 0x2c);
const Color textColor = Color.fromARGB(255, 0x00, 0x25, 0x68);
const Color iconColor = Color.fromARGB(255, 143, 143, 143);
const Color secondarybackgroundColor = Color.fromARGB(100, 0xe3, 0xf3, 0xff);
const Color textFieldColor = Color.fromARGB(255, 228, 243, 255);
const Color progressColor = Color.fromARGB(255, 71, 75, 77);
const Color vibrantBlue = Color.fromARGB(255, 0x1d, 0x65, 0xe9);
const Color cardColor = Color.fromARGB(
    255, 217, 217, 217); // TODO : looks trash , use textFieldColor
List<Color> gradientColors = [
  const Color.fromARGB(255, 0x0b, 0x1d, 0x33),
  const Color.fromARGB(255, 0x00, 0x23, 0x66),
];

InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  fillColor: textFieldColor,
  filled: true,
  hintStyle: const TextStyle(color: textColor),
  floatingLabelStyle: TextStyle(
    backgroundColor: Colors.grey[300],
  ),
  suffixIconColor: iconColor,
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide.none,
  ),
);
// InputDecorationTheme darkInputDecorationTheme = inputDecorationTheme.copyWith(
//   fillColor: Colors.grey[800],
//   floatingLabelStyle: TextStyle(
//     backgroundColor: Colors.grey[800],
//   ),
// );

ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
  style: ButtonStyle(
    backgroundColor: WidgetStateProperty.all(buttonColor),
    foregroundColor: const WidgetStatePropertyAll(textColor),
    elevation: const WidgetStatePropertyAll(0),
  ),
);

TextButtonThemeData textButtonTheme = TextButtonThemeData(
  style: ButtonStyle(
    foregroundColor: WidgetStateProperty.all(textColor), //changed to blue
  ),
);

IconThemeData iconTheme = const IconThemeData(color: iconColor);

TextTheme textTheme =
    const TextTheme().apply(bodyColor: textColor, displayColor: textColor);

BottomNavigationBarThemeData bottomNavigationBarTheme =
    const BottomNavigationBarThemeData(
  backgroundColor: Color.fromARGB(255, 0xe3, 0xf3, 0xff),
  selectedItemColor: Color.fromARGB(255, 0x1d, 0x65, 0xe9),
  unselectedItemColor: Colors.black,
  selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
  unselectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
);

CardTheme cardTheme = const CardTheme(
  elevation: 0,
  color: cardColor,
);

ProgressIndicatorThemeData progressIndicatorTheme = const ProgressIndicatorThemeData(
  color: progressColor,
);

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: colorSchemeSeed,
  brightness: Brightness.light,
  fontFamily: 'Inter',
  inputDecorationTheme: inputDecorationTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  textButtonTheme: textButtonTheme,
  progressIndicatorTheme: progressIndicatorTheme,
  bottomNavigationBarTheme: bottomNavigationBarTheme,
  textTheme: textTheme,
  iconTheme: iconTheme,
  cardTheme: cardTheme,
);
// ThemeData darkTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.dark,
//     inputDecorationTheme: darkInputDecorationTheme);
