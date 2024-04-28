import 'package:flutter/material.dart';

Color colorSchemeSeed = const Color.fromARGB(255, 0xFF, 0xC7, 0x00);
Color textColor = const Color.fromARGB(255, 0x00, 0x25, 0x68);
Color iconColor = const Color.fromARGB(255, 143, 143, 143);

InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  fillColor: const Color.fromARGB(255, 0xE3, 0xF3, 0xFF),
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

ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
  style: ButtonStyle(
    minimumSize: MaterialStateProperty.all(Size.fromHeight(60)),
    backgroundColor: MaterialStateProperty.all(colorSchemeSeed),
    foregroundColor: MaterialStatePropertyAll(textColor),
  ),
);

TextButtonThemeData textButtonTheme = TextButtonThemeData(
  style: ButtonStyle(
    foregroundColor: MaterialStateProperty.all(textColor),
  ),
);

IconThemeData iconTheme = IconThemeData(color: iconColor);

TextTheme textTheme =
    const TextTheme().apply(bodyColor: textColor, displayColor: textColor);


ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: colorSchemeSeed,
  brightness: Brightness.light,
  fontFamily: 'Inter',
  inputDecorationTheme: inputDecorationTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  textButtonTheme: textButtonTheme,
  textTheme: textTheme,
  iconTheme: iconTheme,
);
// ThemeData darkTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.dark,
//     inputDecorationTheme: darkInputDecorationTheme);
