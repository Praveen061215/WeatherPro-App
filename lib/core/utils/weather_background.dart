import 'package:flutter/material.dart';

class WeatherBackground {
  static LinearGradient getGradient(String weatherCondition, bool isDaytime) {
    final condition = weatherCondition.toLowerCase();
    
    // Clear/Sunny
    if (condition.contains('clear') || condition.contains('sunny')) {
      return isDaytime
          ? const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF4A90E2), // Bright blue
                Color(0xFF50C9FF), // Sky blue
                Color(0xFFFFA07A), // Light coral
                Color(0xFFFFD700), // Gold
              ],
              stops: [0.0, 0.4, 0.7, 1.0],
            )
          : const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0F2027), // Dark blue
                Color(0xFF203A43), // Medium dark
                Color(0xFF2C5364), // Lighter dark
              ],
            );
    }
    
    // Cloudy
    if (condition.contains('cloud')) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF757F9A), // Gray blue
          Color(0xFFD7DDE8), // Light gray
          Color(0xFFB4C6D9), // Soft blue gray
        ],
      );
    }
    
    // Rain
    if (condition.contains('rain') || condition.contains('drizzle')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF2C3E50), // Dark slate
          Color(0xFF4CA1AF), // Teal
          Color(0xFF5F9EA0), // Cadet blue
        ],
      );
    }
    
    // Thunderstorm
    if (condition.contains('thunder') || condition.contains('storm')) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF141E30), // Very dark blue
          Color(0xFF243B55), // Dark blue
          Color(0xFF4B79A1), // Steel blue
        ],
      );
    }
    
    // Snow
    if (condition.contains('snow')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFE0EAFC), // Light blue
          Color(0xFFCFDEF3), // Soft blue
          Color(0xFFFFFFFF), // White
        ],
      );
    }
    
    // Mist/Fog
    if (condition.contains('mist') || 
        condition.contains('fog') || 
        condition.contains('haze')) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFBDC3C7), // Silver
          Color(0xFFECF0F1), // Light gray
          Color(0xFFD5D8DC), // Pale gray
        ],
      );
    }
    
    // Default gradient
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF2E3192),
        Color(0xFF1BFFFF),
      ],
    );
  }
  
  static Color getAccentColor(String weatherCondition) {
    final condition = weatherCondition.toLowerCase();
    
    if (condition.contains('clear') || condition.contains('sunny')) {
      return const Color(0xFFFFD700); // Gold
    }
    if (condition.contains('cloud')) {
      return const Color(0xFF9E9E9E); // Gray
    }
    if (condition.contains('rain')) {
      return const Color(0xFF4CA1AF); // Teal
    }
    if (condition.contains('thunder')) {
      return const Color(0xFFFFEB3B); // Yellow
    }
    if (condition.contains('snow')) {
      return const Color(0xFFE3F2FD); // Light blue
    }
    
    return const Color(0xFF1BFFFF); // Default cyan
  }
  
  static IconData getWeatherIcon(String weatherCondition) {
    final condition = weatherCondition.toLowerCase();
    
    if (condition.contains('clear') || condition.contains('sunny')) {
      return Icons.wb_sunny;
    }
    if (condition.contains('cloud')) {
      return Icons.cloud;
    }
    if (condition.contains('rain')) {
      return Icons.water_drop;
    }
    if (condition.contains('thunder')) {
      return Icons.flash_on;
    }
    if (condition.contains('snow')) {
      return Icons.ac_unit;
    }
    if (condition.contains('mist') || condition.contains('fog')) {
      return Icons.blur_on;
    }
    
    return Icons.wb_cloudy;
  }
  
  static List<Color> getParticleColors(String weatherCondition) {
    final condition = weatherCondition.toLowerCase();
    
    if (condition.contains('rain')) {
      return [
        Colors.blue.withValues(alpha: 0.3),
        Colors.lightBlue.withValues(alpha: 0.2),
      ];
    }
    if (condition.contains('snow')) {
      return [
        Colors.white.withValues(alpha: 0.6),
        Colors.blue.shade50.withValues(alpha: 0.4),
      ];
    }
    if (condition.contains('clear') || condition.contains('sunny')) {
      return [
        Colors.yellow.withValues(alpha: 0.2),
        Colors.orange.withValues(alpha: 0.1),
      ];
    }
    
    return [
      Colors.white.withValues(alpha: 0.1),
      Colors.white.withValues(alpha: 0.05),
    ];
  }
}
