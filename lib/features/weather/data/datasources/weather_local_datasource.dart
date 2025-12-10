import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

abstract class WeatherLocalDataSource {
  Future<WeatherModel?> getLastWeather();
  Future<void> cacheWeather(WeatherModel weather);
  Future<void> clearCache();
}

class WeatherLocalDataSourceImpl implements WeatherLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String cachedWeatherKey = 'CACHED_WEATHER';

  WeatherLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<WeatherModel?> getLastWeather() async {
    final jsonString = sharedPreferences.getString(cachedWeatherKey);
    if (jsonString != null) {
      return WeatherModel.fromJson(json.decode(jsonString));
    }
    return null;
  }

  @override
  Future<void> cacheWeather(WeatherModel weather) async {
    await sharedPreferences.setString(
      cachedWeatherKey,
      json.encode(weather.toJson()),
    );
  }

  @override
  Future<void> clearCache() async {
    await sharedPreferences.remove(cachedWeatherKey);
  }
}
