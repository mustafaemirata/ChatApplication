import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFF8F9FA),
  colorScheme: ColorScheme.light(
    primary: const Color(0xFF2196F3),
    primaryContainer: const Color(0xFFBBDEFB),
    secondary: const Color(0xFFE3F2FD),
    secondaryContainer: const Color(0xFFB3E5FC),
    surface: Colors.white,
    surfaceVariant: const Color(0xFFF5F5F5),
    background: const Color(0xFFF8F9FA),
    onPrimary: Colors.white,
    onSecondary: const Color(0xFF1976D2),
    onSurface: const Color(0xFF212121),
    onBackground: const Color(0xFF212121),
    tertiary: const Color(0xFF64B5F6),
    outline: const Color(0xFFE0E0E0),
    shadow: Colors.black.withOpacity(0.1),
  ),
  appBarTheme: const AppBarTheme(
    elevation: 0,
    centerTitle: true,
    backgroundColor: Colors.white,
    foregroundColor: Color(0xFF2196F3),
    titleTextStyle: TextStyle(
      color: Color(0xFF2196F3),
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
  ),
  cardTheme: CardThemeData(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    color: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  ),
);
