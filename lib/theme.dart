
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF87CEEB),
    scaffoldBackgroundColor: const Color(0xFFF0F8FF),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF87CEEB),
      brightness: Brightness.light,
      primary: const Color(0xFF0077B6),
      secondary: const Color(0xFFFFD700),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.montserrat(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87),
      bodyLarge: GoogleFonts.montserrat(fontSize: 16, color: Colors.black54),
      labelLarge: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF0077B6),
      elevation: 5,
      shadowColor: Colors.black.withAlpha(128),
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: GoogleFonts.montserrat(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF023E8A),
    scaffoldBackgroundColor: const Color(0xFF001233),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF023E8A),
      brightness: Brightness.dark,
      primary: const Color(0xFF0077B6),
      secondary: const Color(0xFFFFD700),
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.montserrat(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
      bodyLarge: GoogleFonts.montserrat(fontSize: 16, color: Colors.white70),
      labelLarge: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF001233),
      elevation: 5,
      shadowColor: Colors.black.withAlpha(128),
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: GoogleFonts.montserrat(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
    ),
  );
}
