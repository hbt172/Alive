import 'package:flutter/material.dart';

/// Centralized color palette matching the Alive app design reference.
abstract final class AppColors {
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF808080);
  static const Color inputBackground = Color(0xFFF5F5F5);
  static const Color lightGreen = Color(0xFF8DC63F);
  static const Color darkGreen = Color(0xFF009444);
  static const Color followYellow = Color(0xFFFFD54F);
  static const Color followLightYellow = Color(0xFFFCFC00);
  static const Color notificationRed = Color(0xFFE53935);
  static const Color tabInactive = Color(0xFFB0B0B0);
  static const Color chipInactiveBorder = Color(0xFFE0E0E0);
  static const Color overlayDark = Color(0x99000000);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [lightGreen, darkGreen],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF9ACD32), Color(0xFF009444)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bottomNavGradient = LinearGradient(
    colors: [Color(0xFF7CB342), Color(0xFF009444)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
