import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xffFF4000);

  // ── Light Theme ──────────────────────────────────────────────────
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color.fromARGB(255, 0, 0, 0),
    scaffoldBackgroundColor: const Color(0xffF3F4F6),
    colorScheme: const ColorScheme.light(
      primary: Color.fromARGB(255, 0, 0, 0),
      secondary: Color(0xff000710),
      surface: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xffF3F4F6),
      foregroundColor: Color(0xff000710),
      elevation: 0,
    ),
    cardTheme: const CardThemeData(
      color: Colors.white,
      elevation: 1,
    ),
    dividerTheme: DividerThemeData(
      color: Colors.grey.shade300,
      thickness: 0.8,
    ),
    iconTheme: const IconThemeData(color: Color(0xff000710)),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color.fromARGB(255, 0, 0, 0),
      unselectedItemColor: Color.fromARGB(255, 122, 122, 122),
    ),
    textTheme: GoogleFonts.spaceGroteskTextTheme(
      const TextTheme(
        bodyLarge: TextStyle(color: Color(0xff000710)),
        bodyMedium: TextStyle(color: Color(0xff000710)),
        bodySmall: TextStyle(color: Color(0xff000710)),
        titleLarge: TextStyle(color: Color(0xff000710)),
        titleMedium: TextStyle(color: Color(0xff000710)),
        titleSmall: TextStyle(color: Color(0xff000710)),
        labelLarge: TextStyle(color: Color(0xff000710)),
        labelMedium: TextStyle(color: Color(0xff000710)),
        labelSmall: TextStyle(color: Color(0xff000710)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF0F0F0),
      hintStyle: GoogleFonts.spaceGrotesk(
        color: const Color(0xFF1E1E2457),
        fontWeight: FontWeight.w400,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
            color: const Color(0xFF1E1E2457).withValues(alpha: 0.25),
            width: 0.8),
        borderRadius: BorderRadius.circular(50),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xff000710), width: 1),
        borderRadius: BorderRadius.circular(50),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 0.8),
        borderRadius: BorderRadius.circular(50),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 1),
        borderRadius: BorderRadius.circular(50),
      ),
    ),
  );

  // ── Dark Theme ───────────────────────────────────────────────────
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color.fromARGB(255, 255, 255, 255),
    scaffoldBackgroundColor: const Color(0xff121212),
    colorScheme: const ColorScheme.dark(
      primary: Color.fromARGB(255, 255, 255, 255),
      secondary: Colors.white,
      surface: Color(0xff1E1E1E),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xff121212),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    cardTheme: const CardThemeData(
      color: Color(0xff2C2C2C),
      elevation: 1,
    ),
    dividerTheme: const DividerThemeData(
      color: Colors.white24,
      thickness: 0.8,
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xff1E1E1E),
      selectedItemColor: Color.fromARGB(255, 255, 255, 255),
      unselectedItemColor: Colors.grey,
    ),
    textTheme: GoogleFonts.spaceGroteskTextTheme(
      const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        bodySmall: TextStyle(color: Colors.white70),
        titleLarge: TextStyle(color: Colors.white),
        titleMedium: TextStyle(color: Colors.white),
        titleSmall: TextStyle(color: Colors.white),
        labelLarge: TextStyle(color: Colors.white),
        labelMedium: TextStyle(color: Colors.white),
        labelSmall: TextStyle(color: Colors.white70),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xff2C2C2C),
      hintStyle: GoogleFonts.spaceGrotesk(
        color: Colors.white54,
        fontWeight: FontWeight.w400,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.white24, width: 0.8),
        borderRadius: BorderRadius.circular(50),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(50),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 0.8),
        borderRadius: BorderRadius.circular(50),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 1),
        borderRadius: BorderRadius.circular(50),
      ),
    ),
  );
}