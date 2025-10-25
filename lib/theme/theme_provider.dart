import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData;

  ThemeProvider() : _themeData = _lightTheme;

  ThemeData get themeData => _themeData;

  static final ThemeData _lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: const Color(0xFFC20000), // Main Red
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFC20000),
      secondary: const Color(0xFF0056A2), // Blue
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Light Gray
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFC20000),
      foregroundColor: Colors.white,
      elevation: 4,
      titleTextStyle: TextStyle(
        fontSize: 22, 
        fontWeight: FontWeight.bold,
        color: Colors.white
        ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFC20000), // Main Red
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFC20000), width: 2),
      ),
    ),
     cardTheme: CardTheme(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
  );

  void toggleTheme() {
    // In the future, we can add a dark theme here
    notifyListeners();
  }
}
