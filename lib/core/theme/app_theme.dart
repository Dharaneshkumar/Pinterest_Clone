import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color pinterestRed = Color(0xFFE60023);
  static const Color black = Color(0xFF111111);
  static const Color pitchBlack = Color(0xFF000000);
  static const Color darkGray = Color(0xFF767676);
  static const Color lightGray = Color(0xFFE9E9E9);
  static const Color surfaceGray = Color(0xFF2B2B2B);
  static const Color white = Colors.white;

  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final primaryColor = isDark ? white : black;
    final backgroundColor = isDark ? pitchBlack : white;
    final surfaceColor = isDark ? Color(0xFF1A1A1A) : white;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: pinterestRed,
        brightness: brightness,
        primary: pinterestRed,
        onPrimary: white,
        surface: surfaceColor,
        onSurface: primaryColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          color: primaryColor,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          color: primaryColor,
        ),
        labelMedium: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: darkGray,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: primaryColor),
        titleTextStyle: TextStyle(
          color: primaryColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: primaryColor,
        unselectedItemColor: darkGray,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        backgroundColor: backgroundColor,
        elevation: 0,
      ),
    );
  }
}
