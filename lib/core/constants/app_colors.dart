import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF4C5FFF);
  static const Color primaryLight = Color(0xFF6B7DFF);
  static const Color primaryDark = Color(0xFF3345E5);

  // Background Colors
  static const Color background = Color(0xFFF5F6FA);
  static const Color white = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Text Colors
  static const Color textPrimary = Color(0xFF1A1D2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);

  // Action Colors
  static const Color purple = Color(0xFF9B6BB4);
  static const Color darkPurple = Color(0xFF6B5B95);
  static const Color lightPurple = Color(0xFFB4A0D0);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Chart Colors
  static const Color chartPurple = Color(0xFF8B5CF6);
  static const Color chartPink = Color(0xFFEC4899);

  // Gradient Colors
  static LinearGradient primaryGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  // Shadow Color
  static Color shadow = Colors.black.withOpacity(0.1);
}