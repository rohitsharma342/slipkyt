import 'package:flutter/material.dart';

class AppConstants {
  // Colors
  static const Color primaryColor = Color(0xFF6366F1);
  static const Color secondaryColor = Color(0xFF8B5CF6);
  static const Color accentColor = Color(0xFFF59E0B);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Colors.white;
  static const Color textColor = Color(0xFF1E293B);
  static const Color greyColor = Color(0xFF64748B);
  static const Color lightGreyColor = Color(0xFFF1F5F9);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color successColor = Color(0xFF10B981);
  
  // Categories
  static const List<String> categories = [
    'All',
    'Origami',
    'Scrapbook',
    'Cards',
    'Decorations',
    'Supplies',
  ];
  
  // App Info
  static const String appName = 'Slipkyt';
  static const String appVersion = '1.0.0';
  
  // API Endpoints (if needed for future use)
  static const String baseUrl = 'https://api.slipkyt.com';
  
  // Spacing
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Border Radius
  static const double defaultBorderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 20.0;
}