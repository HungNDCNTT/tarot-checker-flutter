import 'package:flutter/material.dart';

/// Mystical dark theme color palette for the Tarot app.
class AppColors {
  AppColors._();

  // Primary colors
  static const Color primaryDark = Color(0xFF0D0B1E);
  static const Color primaryPurple = Color(0xFF6C3FB5);
  static const Color primaryGold = Color(0xFFD4A843);
  static const Color accentPurple = Color(0xFF9B6DFF);
  static const Color accentGold = Color(0xFFFFD700);

  // Background gradients
  static const Color bgGradientStart = Color(0xFF0D0B1E);
  static const Color bgGradientMiddle = Color(0xFF1A1040);
  static const Color bgGradientEnd = Color(0xFF2D1B69);

  // Surface colors
  static const Color surfaceDark = Color(0xFF1A1333);
  static const Color surfaceCard = Color(0xFF241C42);
  static const Color surfaceElevated = Color(0xFF2E2455);

  // Text colors
  static const Color textPrimary = Color(0xFFF0E6FF);
  static const Color textSecondary = Color(0xFFB8A8D9);
  static const Color textGold = Color(0xFFD4A843);
  static const Color textMuted = Color(0xFF7B6B9E);

  // Accent & state colors
  static const Color starGlow = Color(0xFFFFD700);
  static const Color cardBack = Color(0xFF3D2D6B);
  static const Color cardBorder = Color(0xFF6C3FB5);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE57373);
  static const Color warning = Color(0xFFFFB74D);

  // Chip/button colors
  static const Color chipSelected = Color(0xFF6C3FB5);
  static const Color chipUnselected = Color(0xFF2E2455);

  // Mystical background gradient
  static const LinearGradient mysticalGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [bgGradientStart, bgGradientMiddle, bgGradientEnd],
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD4A843), Color(0xFFFFD700), Color(0xFFD4A843)],
  );
}
