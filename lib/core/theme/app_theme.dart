import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.deepBlue,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.turquoise,
      background: AppColors.deepBlue,
      primary: AppColors.turquoise,
      secondary: AppColors.coral,
    ),
    textTheme: TextTheme(
      headlineLarge: GoogleFonts.carterOne(
        fontSize: 28,
        color: AppColors.yellow,
      ),
      bodyLarge: GoogleFonts.openSans(
        fontSize: 16,
        color: AppColors.beige,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.turquoise,
      titleTextStyle: GoogleFonts.carterOne(
        color: Colors.white,
        fontSize: 22,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.turquoise,
      selectedItemColor: AppColors.yellow,
      unselectedItemColor: AppColors.beige.withOpacity(0.7),
    ),
  );
}
