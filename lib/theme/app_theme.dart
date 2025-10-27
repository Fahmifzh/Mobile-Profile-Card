import 'package:flutter/material.dart';

class AppTheme {
  // Tema terang (pastel)
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF9FAFB), // putih keabu lembut
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF9AD0EC), // biru pastel
      secondary: Color(0xFFFFC1CC), // pink pastel lembut
      surface: Color(0xFFFFFFFF),
      onPrimary: Colors.white,
      onSecondary: Colors.black87,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF9AD0EC),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    cardColor: const Color(0xFFFFFFFF),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.black87, fontSize: 15),
      titleLarge: TextStyle(color: Color(0xFF444444), fontWeight: FontWeight.bold),
    ),
    fontFamily: 'Poppins',
  );

  // Tema gelap (elegan lembut)
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF1B1B2F), // abu keunguan
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF5DA3FA), // biru lembut elegan
      secondary: Color(0xFFB088F9), // ungu pastel
      surface: Color(0xFF22223B),
      onPrimary: Colors.white,
      onSecondary: Colors.white70,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF5DA3FA),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    cardColor: const Color(0xFF22223B),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.white70, fontSize: 15),
      titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    ),
    fontFamily: 'Poppins',
  );
}
