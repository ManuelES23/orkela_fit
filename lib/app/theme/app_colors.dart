import 'package:flutter/material.dart';

abstract final class AppColors {
  // Dark theme colors
  static const darkBackground = Color(0xFF0A0A0A);
  static const darkSurface = Color(0xFF121212);
  static const darkSurfaceVariant = Color(0xFF1E1E1E);
  static const darkSurfaceHigh = Color(0xFF2A2A2A);
  static const darkOutline = Color(0xFF333333);

  // Light theme colors
  static const lightBackground = Color(0xFFFAFAFA);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSurfaceVariant = Color(0xFFF5F5F5);
  static const lightSurfaceHigh = Color(0xFFEEEEEE);
  static const lightOutline = Color(0xFFE0E0E0);

  // Accent colors
  static const primaryGreen = Color(0xFF00E676);
  static const primaryGreenLight = Color(0xFF00C853);
  static const secondaryOrange = Color(0xFFFF6D00);
  static const secondaryOrangeLight = Color(0xFFE65100);

  // Text colors - dark theme
  static const darkOnBackground = Color(0xFFFFFFFF);
  static const darkOnSurface = Color(0xFFE0E0E0);
  static const darkOnSurfaceVariant = Color(0xFFB3B3B3);
  static const darkDisabled = Color(0xFF666666);

  // Text colors - light theme
  static const lightOnBackground = Color(0xFF121212);
  static const lightOnSurface = Color(0xFF333333);
  static const lightOnSurfaceVariant = Color(0xFF757575);
  static const lightDisabled = Color(0xFFBDBDBD);

  // Semantic
  static const error = Color(0xFFCF6679);
  static const onPrimary = Color(0xFF0A0A0A);
}
