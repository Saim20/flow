import 'package:flutter/material.dart';

//Color colorSchemeSeed = const Color.fromARGB(255, 0xFF, 0xC7, 0x00);
Color darkBlue = const Color.fromARGB(255, 25, 45, 70);
Color colorSchemeSeed = Colors.blue;
Color buttonColor = const Color.fromARGB(255, 0xFF, 0xC7, 0x00);
Color textButtonColor = const Color.fromARGB(255, 0xff, 0xab, 0x2c);
Color textColor = const Color.fromARGB(255, 0x00, 0x25, 0x68);
Color iconColor = const Color.fromARGB(255, 143, 143, 143);
Color secondarybackgroundColor = const Color.fromARGB(100, 0xe3, 0xf3, 0xff);
Color textFieldColor = const Color.fromARGB(255, 228, 243, 255);
Color progressColor = const Color.fromARGB(255, 71, 75, 77);
Color vibrantBlue = const Color.fromARGB(255, 0x1d, 0x65, 0xe9);
Color cardColor = const Color.fromARGB(
    255, 0xd9, 0xd9, 0xd9); // TODO : looks trash , use textFieldColor
List<Color> gradientColors = [
  const Color.fromARGB(255, 0x0b, 0x1d, 0x33),
  const Color.fromARGB(255, 0x00, 0x23, 0x66),
];

InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  fillColor: textFieldColor,
  filled: true,
  hintStyle: TextStyle(color: textColor),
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

// ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
//   style: ButtonStyle(
//     minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
//     backgroundColor: WidgetStateProperty.all(buttonColor),
//     foregroundColor: WidgetStatePropertyAll(textColor),
//   ),
// );

TextButtonThemeData textButtonTheme = TextButtonThemeData(
  style: ButtonStyle(
    foregroundColor: WidgetStateProperty.all(textColor), //changed to blue
  ),
);

IconThemeData iconTheme = IconThemeData(color: iconColor);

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

CardTheme cardTheme = CardTheme(
  elevation: 0,
  color: cardColor,
);

ProgressIndicatorThemeData progressIndicatorTheme = ProgressIndicatorThemeData(
  color: progressColor,
);

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: colorSchemeSeed,
  brightness: Brightness.light,
  fontFamily: 'Inter',
  inputDecorationTheme: inputDecorationTheme,
  //elevatedButtonTheme: elevatedButtonTheme,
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
