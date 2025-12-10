import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Purple/Blue Theme (New Reference Design)
  static const primary = Color(0xFF6C63FF);      // Vibrant Purple
  static const primaryDark = Color(0xFF4B42D9);  // Deep Purple
  static const primaryLight = Color(0xFF9D97FF); // Light Purple
  
  // Secondary Colors
  static const secondary = Color(0xFF5B6EFF);    // Blue Purple
  static const accent = Color(0xFFFF6B9D);       // Pink Accent
  static const accentOrange = Color(0xFFFFA726); // Bright Orange
  
  // Success, Warning, Error
  static const success = Color(0xFF4CAF50);      // Green
  static const warning = Color(0xFFFFC107);      // Amber
  static const error = Color(0xFFFF5252);        // Red
  static const info = Color(0xFF2196F3);         // Blue
  
  // Neutral Colors
  static const dark = Color(0xFF1A1A2E);         // Very Dark Blue
  static const darkSecondary = Color(0xFF2D2D44);
  static const light = Color(0xFFF8F9FA);        // Off White
  static const lightSecondary = Color(0xFFE9ECEF);
  
  // Card Background - Purple Theme
  static const cardBg = Color(0xFF7B73E8);       // Purple Card
  static const cardBgLight = Color(0xFF9D97FF);  // Light Purple Card
  static const cardBgDark = Color(0xFF5B54C7);   // Dark Purple Card
  static const cardBgCyan = Color(0xFF4DD0E1);   // Cyan Card (for variety)
  
  // Background Gradients - Purple/Blue Theme
  static const gradientPurple = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E3192), Color(0xFF1BFFFF)], // Deep Blue to Cyan
  );
  
  static const gradientPink = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4A4E9A), Color(0xFF7B73E8)], // Purple gradient
  );
  
  static const gradientBlue = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3949AB), Color(0xFF5E72E4)], // Blue gradient
  );
  
  static const gradientSunrise = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B9D), Color(0xFFFFA726)], // Pink to Orange
  );
  
  static const gradientNight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A2E), Color(0xFF2D2D44)], // Dark gradient
  );
  
  // Glassmorphism
  static const glassBg = Color(0x1AFFFFFF);
  static const glassBorder = Color(0x33FFFFFF);
  
  // Weather Condition Colors
  static const sunnyColor = Color(0xFFFFBE0B);
  static const rainyColor = Color(0xFF4A90E2);
  static const cloudyColor = Color(0xFF95A3B3);
  static const stormyColor = Color(0xFF6C5CE7);
  static const nightColor = Color(0xFF1A237E);
  static const snowColor = Color(0xFFE8F4F8);
  static const fogColor = Color(0xFFB2BEC3);
}
