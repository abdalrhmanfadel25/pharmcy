import 'package:flutter/material.dart';

class AppTheme {
  static final mainTheme = ThemeData(
    primaryColor: const Color(0xFF2C2F4A),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2C2F4A),
      primary: const Color(0xFF2C2F4A),
      secondary: const Color(0xFFDBA4B4),
      background: const Color(0xFFF7F3F5),
      surface: Colors.white,
      onSurface: Colors.black87,
      onPrimary: Colors.white,
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F3F5),
    useMaterial3: true,
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF2C2F4A), width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      hintStyle: TextStyle(color: Colors.grey[600]),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2C2F4A),
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    textTheme: Typography.material2021().black.apply(
      fontFamily: 'Poppins',
      bodyColor: Colors.black87,
      displayColor: const Color(0xFF2C2F4A),
    ),
  );
}