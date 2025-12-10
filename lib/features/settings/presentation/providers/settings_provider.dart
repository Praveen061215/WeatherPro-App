import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/core/services/notification_service.dart';

class SettingsProvider extends ChangeNotifier {
  final SharedPreferences prefs;

  SettingsProvider(this.prefs) {
    _loadSettings();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    await NotificationService.initialize();
    if (_notificationsEnabled) {
      await NotificationService.requestPermissions();
    }
  }

  // Temperature unit: 'celsius' or 'fahrenheit'
  String _temperatureUnit = 'celsius';
  String get temperatureUnit => _temperatureUnit;

  // Wind speed unit: 'ms', 'kmh', 'mph'
  String _windSpeedUnit = 'ms';
  String get windSpeedUnit => _windSpeedUnit;

  // Pressure unit: 'hpa', 'mmhg', 'inhg'
  String _pressureUnit = 'hpa';
  String get pressureUnit => _pressureUnit;

  // Notifications enabled
  bool _notificationsEnabled = true;
  bool get notificationsEnabled => _notificationsEnabled;

  // Daily forecast enabled
  bool _dailyForecastEnabled = true;
  bool get dailyForecastEnabled => _dailyForecastEnabled;

  void _loadSettings() {
    _temperatureUnit = prefs.getString('temperatureUnit') ?? 'celsius';
    _windSpeedUnit = prefs.getString('windSpeedUnit') ?? 'ms';
    _pressureUnit = prefs.getString('pressureUnit') ?? 'hpa';
    _notificationsEnabled = prefs.getBool('notificationsEnabled') ?? true;
    _dailyForecastEnabled = prefs.getBool('dailyForecastEnabled') ?? true;
    notifyListeners();
  }

  Future<void> setTemperatureUnit(String unit) async {
    _temperatureUnit = unit;
    await prefs.setString('temperatureUnit', unit);
    notifyListeners();
  }

  Future<void> setWindSpeedUnit(String unit) async {
    _windSpeedUnit = unit;
    await prefs.setString('windSpeedUnit', unit);
    notifyListeners();
  }

  Future<void> setPressureUnit(String unit) async {
    _pressureUnit = unit;
    await prefs.setString('pressureUnit', unit);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    _notificationsEnabled = enabled;
    await prefs.setBool('notificationsEnabled', enabled);
    
    if (enabled) {
      // Request permissions when enabling
      await NotificationService.requestPermissions();
      // Send a test notification
      await NotificationService.sendNotification(
        title: '🌤️ Weather Alerts Enabled',
        body: 'You will now receive weather alerts and updates!',
      );
    } else {
      // Cancel all notifications when disabling
      await NotificationService.cancelAll();
    }
    
    notifyListeners();
  }

  Future<void> setDailyForecastEnabled(bool enabled) async {
    _dailyForecastEnabled = enabled;
    await prefs.setBool('dailyForecastEnabled', enabled);
    notifyListeners();
  }

  // Helper methods for display
  String get temperatureUnitDisplay {
    return _temperatureUnit == 'celsius' ? '°C' : '°F';
  }

  String get windSpeedUnitDisplay {
    switch (_windSpeedUnit) {
      case 'ms':
        return 'm/s';
      case 'kmh':
        return 'km/h';
      case 'mph':
        return 'mph';
      default:
        return 'm/s';
    }
  }

  String get pressureUnitDisplay {
    switch (_pressureUnit) {
      case 'hpa':
        return 'hPa';
      case 'mmhg':
        return 'mmHg';
      case 'inhg':
        return 'inHg';
      default:
        return 'hPa';
    }
  }

  // Convert temperature
  double convertTemperature(double celsius) {
    if (_temperatureUnit == 'fahrenheit') {
      return (celsius * 9 / 5) + 32;
    }
    return celsius;
  }

  // Convert wind speed (from m/s)
  double convertWindSpeed(double ms) {
    switch (_windSpeedUnit) {
      case 'kmh':
        return ms * 3.6;
      case 'mph':
        return ms * 2.237;
      default:
        return ms;
    }
  }

  // Convert pressure (from hPa)
  double convertPressure(double hpa) {
    switch (_pressureUnit) {
      case 'mmhg':
        return hpa * 0.750062;
      case 'inhg':
        return hpa * 0.02953;
      default:
        return hpa;
    }
  }
}
