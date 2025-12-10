import 'package:flutter/material.dart';

class TimeBasedTheme {
  /// Get gradient based on current time of day
  static LinearGradient getTimeBasedGradient() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 18) {
      // Daytime (6 AM - 6 PM): Light blue gradient
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF87CEEB), // Sky blue
          Color(0xFF4A90E2), // Medium blue
          Color(0xFF5B9BD5), // Soft blue
        ],
        stops: [0.0, 0.5, 1.0],
      );
    } else {
      // Nighttime (6 PM - 6 AM): Dark blue gradient
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF1A237E), // Deep navy blue
          Color(0xFF283593), // Indigo blue
          Color(0xFF3949AB), // Royal blue
        ],
        stops: [0.0, 0.5, 1.0],
      );
    }
  }
  
  /// Get time period name
  static String getTimePeriod() {
    final hour = DateTime.now().hour;
    
    if (hour >= 5 && hour < 12) {
      return 'Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Afternoon';
    } else if (hour >= 17 && hour < 20) {
      return 'Evening';
    } else {
      return 'Night';
    }
  }
  
  /// Get greeting based on time
  static String getGreeting() {
    final hour = DateTime.now().hour;
    
    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good Afternoon';
    } else if (hour >= 17 && hour < 20) {
      return 'Good Evening';
    } else {
      return 'Good Night';
    }
  }
  
  /// Get icon based on time
  static IconData getTimeIcon() {
    final hour = DateTime.now().hour;
    
    if (hour >= 5 && hour < 12) {
      return Icons.wb_sunny_rounded; // Morning sun
    } else if (hour >= 12 && hour < 17) {
      return Icons.wb_sunny; // Afternoon sun
    } else if (hour >= 17 && hour < 20) {
      return Icons.wb_twilight_rounded; // Evening sunset
    } else {
      return Icons.nights_stay_rounded; // Night moon
    }
  }
  
  /// Check if it's daytime
  static bool isDaytime() {
    final hour = DateTime.now().hour;
    return hour >= 6 && hour < 18;
  }
  
  /// Get accent color based on time
  static Color getAccentColor() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 18) {
      return const Color(0xFF7B68EE); // Daytime purple accent
    } else {
      return const Color(0xFF9D97FF); // Nighttime light purple accent
    }
  }
  
  /// Get primary text color based on time (for maximum readability)
  static Color getPrimaryTextColor() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 18) {
      return const Color(0xFF1A237E); // Daytime - dark blue text
    } else {
      return Colors.white; // Nighttime - white text
    }
  }
  
  /// Get secondary text color based on time (for subtitles, descriptions)
  static Color getSecondaryTextColor() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 18) {
      return const Color(0xFF283593); // Daytime - medium dark blue
    } else {
      return const Color(0xFFE0E0E0); // Nighttime - light gray
    }
  }
  
  /// Get tertiary text color based on time (for hints, placeholders)
  static Color getTertiaryTextColor() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 18) {
      return const Color(0xFF3949AB); // Daytime - lighter blue
    } else {
      return const Color(0xFFB0B0B0); // Nighttime - medium gray
    }
  }
  
  /// Get glass container overlay color based on time
  static Color getGlassOverlayColor() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 18) {
      return const Color(0xFF1A237E).withValues(alpha: 0.15); // Daytime - dark glass
    } else {
      return Colors.white.withValues(alpha: 0.12); // Nighttime - light glass
    }
  }
  
  /// Get shadow color for text based on time
  static Color getTextShadowColor() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 18) {
      return Colors.white.withValues(alpha: 0.5); // Daytime - light shadow
    } else {
      return Colors.black.withValues(alpha: 0.6); // Nighttime - dark shadow
    }
  }
}
