import 'package:flutter/material.dart';

class AppTheme {
  static const _primaryLight = Color(0xFF4F46E5);
  static const _primaryDark = Color(0xFF818CF8);
  static const _secondary = Color(0xFFFF6B35);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF8FAFF),
    colorScheme: const ColorScheme.light(
      primary: _primaryLight,
      secondary: _secondary,
      surface: Colors.white,
      surfaceVariant: Color(0xFFF1F5F9),
      onSurface: Color(0xFF111827),
      onSurfaceVariant: Color(0xFF6B7280),
      error: Color(0xFFEF4444),
      errorContainer: Color(0xFFFEF2F2),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF8FAFF),
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0D0D1A),
    colorScheme: const ColorScheme.dark(
      primary: _primaryDark,
      secondary: _secondary,
      surface: Color(0xFF1E1E2E),
      surfaceVariant: Color(0xFF2A2A3E),
      onSurface: Color(0xFFF1F5F9),
      onSurfaceVariant: Color(0xFF9CA3AF),
      error: Color(0xFFEF4444),
      errorContainer: Color(0xFF3D1515),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0D0D1A),
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
  );
}
