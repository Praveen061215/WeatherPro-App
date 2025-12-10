import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/core/services/notification_service.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/presentation/providers/weather_state.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherRepository weatherRepository;
  SharedPreferences? _prefs;

  WeatherProvider(this.weatherRepository) {
    _initPrefs();
  }

  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  bool get _notificationsEnabled {
    return _prefs?.getBool('notificationsEnabled') ?? true;
  }

  WeatherState _state = const WeatherState();
  WeatherState get state => _state;

  Future<void> getWeatherByCity(String cityName) async {
    _state = _state.copyWith(status: WeatherStatus.loading);
    notifyListeners();

    final result = await weatherRepository.getCurrentWeather(cityName);
    
    result.fold(
      (failure) {
        _state = _state.copyWith(
          status: WeatherStatus.error,
          errorMessage: failure.message,
        );
      },
      (weather) async {
        _state = _state.copyWith(
          status: WeatherStatus.loaded,
          weather: weather,
        );
        // Also fetch forecast
        _getForecast(cityName);
        
        // Send notifications if enabled
        if (_notificationsEnabled) {
          await NotificationService.checkWeatherAlerts(weather);
        }
      },
    );
    notifyListeners();
  }

  Future<void> getWeatherByCoordinates(double lat, double lon) async {
    _state = _state.copyWith(status: WeatherStatus.loading);
    notifyListeners();

    final result = await weatherRepository.getCurrentWeatherByCoordinates(
      lat,
      lon,
    );
    
    result.fold(
      (failure) {
        _state = _state.copyWith(
          status: WeatherStatus.error,
          errorMessage: failure.message,
        );
      },
      (weather) async {
        _state = _state.copyWith(
          status: WeatherStatus.loaded,
          weather: weather,
        );
        // Also fetch forecast
        _getForecastByCoordinates(lat, lon);
        
        // Send notifications if enabled
        if (_notificationsEnabled) {
          await NotificationService.checkWeatherAlerts(weather);
        }
      },
    );
    notifyListeners();
  }

  Future<void> _getForecast(String cityName) async {
    final result = await weatherRepository.getForecast(cityName);
    
    result.fold(
      (failure) {
        // Silently fail for forecast, keep current weather
      },
      (forecast) {
        _state = _state.copyWith(forecast: forecast);
        notifyListeners();
      },
    );
  }

  Future<void> _getForecastByCoordinates(double lat, double lon) async {
    final result = await weatherRepository.getForecastByCoordinates(lat, lon);
    
    result.fold(
      (failure) {
        // Silently fail for forecast, keep current weather
      },
      (forecast) {
        _state = _state.copyWith(forecast: forecast);
        notifyListeners();
      },
    );
  }

  Future<void> getCurrentLocationWeather() async {
    try {
      // Check permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _state = _state.copyWith(
            status: WeatherStatus.error,
            errorMessage: 'Location permission denied',
          );
          notifyListeners();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _state = _state.copyWith(
          status: WeatherStatus.error,
          errorMessage: 'Location permissions are permanently denied',
        );
        notifyListeners();
        return;
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      await getWeatherByCoordinates(position.latitude, position.longitude);
    } catch (e) {
      _state = _state.copyWith(
        status: WeatherStatus.error,
        errorMessage: 'Failed to get current location: ${e.toString()}',
      );
      notifyListeners();
    }
  }

  void clearError() {
    _state = _state.copyWith(
      status: WeatherStatus.initial,
      errorMessage: null,
    );
    notifyListeners();
  }
}
