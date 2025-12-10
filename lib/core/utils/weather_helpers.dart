import 'package:flutter/material.dart';
import 'package:weather_app/core/constants/app_colors.dart';

class WeatherHelpers {
  static String getWeatherIcon(String condition) {
    final conditionLower = condition.toLowerCase();
    
    if (conditionLower.contains('clear') || conditionLower.contains('sunny')) {
      return '☀️';
    } else if (conditionLower.contains('cloud')) {
      return '☁️';
    } else if (conditionLower.contains('rain') || conditionLower.contains('drizzle')) {
      return '🌧️';
    } else if (conditionLower.contains('thunder') || conditionLower.contains('storm')) {
      return '⛈️';
    } else if (conditionLower.contains('snow')) {
      return '❄️';
    } else if (conditionLower.contains('mist') || conditionLower.contains('fog')) {
      return '🌫️';
    } else if (conditionLower.contains('wind')) {
      return '💨';
    } else {
      return '🌤️';
    }
  }
  
  static Color getWeatherColor(String condition) {
    final conditionLower = condition.toLowerCase();
    
    if (conditionLower.contains('clear') || conditionLower.contains('sunny')) {
      return AppColors.sunnyColor;
    } else if (conditionLower.contains('cloud')) {
      return AppColors.cloudyColor;
    } else if (conditionLower.contains('rain') || conditionLower.contains('drizzle')) {
      return AppColors.rainyColor;
    } else if (conditionLower.contains('thunder') || conditionLower.contains('storm')) {
      return AppColors.stormyColor;
    } else if (conditionLower.contains('snow')) {
      return AppColors.snowColor;
    } else if (conditionLower.contains('mist') || conditionLower.contains('fog')) {
      return AppColors.fogColor;
    } else {
      return AppColors.primary;
    }
  }
  
  static LinearGradient getWeatherGradient(String condition) {
    final conditionLower = condition.toLowerCase();
    
    if (conditionLower.contains('clear') || conditionLower.contains('sunny')) {
      return AppColors.gradientSunrise; // Golden sunshine
    } else if (conditionLower.contains('cloud')) {
      return AppColors.gradientPink; // Forest to spring
    } else if (conditionLower.contains('rain') || conditionLower.contains('drizzle')) {
      return AppColors.gradientBlue; // Ocean blue
    } else if (conditionLower.contains('thunder') || conditionLower.contains('storm')) {
      return AppColors.gradientNight; // Deep teal
    } else if (conditionLower.contains('night')) {
      return AppColors.gradientNight; // Deep teal to sage
    } else {
      return AppColors.gradientPurple; // Emerald to lime (default)
    }
  }
  
  static String getUVIndexDescription(double uvIndex) {
    if (uvIndex < 3) {
      return 'Low';
    } else if (uvIndex < 6) {
      return 'Moderate';
    } else if (uvIndex < 8) {
      return 'High';
    } else if (uvIndex < 11) {
      return 'Very High';
    } else {
      return 'Extreme';
    }
  }
  
  static String getWindDirection(double degrees) {
    if (degrees >= 337.5 || degrees < 22.5) {
      return 'N';
    } else if (degrees >= 22.5 && degrees < 67.5) {
      return 'NE';
    } else if (degrees >= 67.5 && degrees < 112.5) {
      return 'E';
    } else if (degrees >= 112.5 && degrees < 157.5) {
      return 'SE';
    } else if (degrees >= 157.5 && degrees < 202.5) {
      return 'S';
    } else if (degrees >= 202.5 && degrees < 247.5) {
      return 'SW';
    } else if (degrees >= 247.5 && degrees < 292.5) {
      return 'W';
    } else {
      return 'NW';
    }
  }
  
  static String getAirQualityDescription(int aqi) {
    switch (aqi) {
      case 1:
        return 'Good';
      case 2:
        return 'Fair';
      case 3:
        return 'Moderate';
      case 4:
        return 'Poor';
      case 5:
        return 'Very Poor';
      default:
        return 'Unknown';
    }
  }
  
  static double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }
  
  static double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }
  
  static double metersPerSecondToKmPerHour(double mps) {
    return mps * 3.6;
  }
  
  static double metersPerSecondToMilesPerHour(double mps) {
    return mps * 2.237;
  }
}
