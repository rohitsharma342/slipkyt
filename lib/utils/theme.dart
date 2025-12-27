import 'package:flutter/material.dart';
import 'constants.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: MaterialColor(
        AppConstants.primaryColor.value,
        <int, Color>{
          50: AppConstants.primaryColor.withOpacity(0.1),
          100: AppConstants.primaryColor.withOpacity(0.2),
          200: AppConstants.primaryColor.withOpacity(0.3),
          300: AppConstants.primaryColor.withOpacity(0.4),
          400: AppConstants.primaryColor.withOpacity(0.5),
          500: AppConstants.primaryColor,
          600: AppConstants.primaryColor.withOpacity(0.7),
          700: AppConstants.primaryColor.withOpacity(0.8),
          800: AppConstants.primaryColor.withOpacity(0.9),
          900: AppConstants.primaryColor,
        },
      ),
      primaryColor: AppConstants.primaryColor,
      scaffoldBackgroundColor: AppConstants.backgroundColor,
      colorScheme: const ColorScheme.light(
        primary: AppConstants.primaryColor,
        secondary: AppConstants.primaryColor,
        background: AppConstants.backgroundColor,
        surface: AppConstants.backgroundColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppConstants.backgroundColor,
        foregroundColor: AppConstants.textColor,
        elevation: 0,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: AppConstants.textColor,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: TextStyle(
          color: AppConstants.textColor,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: AppConstants.textColor,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppConstants.greyColor,
          fontSize: 14,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}