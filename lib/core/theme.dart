import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color pink = Color(0xFFF02D5E);
  static const Color pinkLight = Color(0xFFFF6B8A);
  static const Color dark = Color(0xFF111118);
  static const Color dark2 = Color(0xFF1A1A24);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF8F7F5);
  static const Color gray = Color(0xFF9999AA);
  static const Color grayLight = Color(0xFFEBEBF0);
  static const Color gold = Color(0xFFF5B942);
  static const Color green = Color(0xFF2ECC71);
  static const Color background = Color(0xFFF0EFF4);

  // Theme Data
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: pink,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.light(
        primary: pink,
        secondary: pinkLight,
        surface: white,
        error: Colors.red,
        onPrimary: white,
        onSecondary: white,
        onSurface: dark,
        onError: white,
      ),
      textTheme: GoogleFonts.dmSansTextTheme().copyWith(
        displayLarge: GoogleFonts.playfairDisplay(color: dark, fontWeight: FontWeight.bold),
        displayMedium: GoogleFonts.playfairDisplay(color: dark, fontWeight: FontWeight.bold),
        displaySmall: GoogleFonts.playfairDisplay(color: dark, fontWeight: FontWeight.bold),
        headlineLarge: GoogleFonts.playfairDisplay(color: dark, fontWeight: FontWeight.bold),
        headlineMedium: GoogleFonts.playfairDisplay(color: dark, fontWeight: FontWeight.bold),
        headlineSmall: GoogleFonts.playfairDisplay(color: dark, fontWeight: FontWeight.bold),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: dark,
        foregroundColor: white,
        elevation: 0,
        centerTitle: false,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: pink,
        unselectedItemColor: gray,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
        unselectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: pink,
          foregroundColor: white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
