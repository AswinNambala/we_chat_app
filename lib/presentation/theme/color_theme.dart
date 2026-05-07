import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    // icons color
      primary: Colors.indigo.shade600,
      // background color
      surface: const Color(0xFFF5F7FB),
      //  card color
      secondary: const Color(0xFFFFFFFF),
      inversePrimary: Colors.grey.shade900,
      tertiary: Colors.white,
      // button color
      surfaceContainer: Colors.indigo,
      // loading color
      error: Colors.green,
      onPrimary: const Color(0xFFDCF8C6)),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.black),
  ),
);

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primary: Colors.indigo.shade300,
    surface: const Color(0xFF0F172A),
    // card color
    secondary: const Color(0xFFF1F5F9),
    inversePrimary: Colors.white,
    tertiary: const Color(0xFF1E293B),
    onPrimary: const Color(0xFF056162),
    surfaceContainer: const Color(0xFF020617),
  ),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: Colors.black),
  ),
);