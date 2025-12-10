import 'package:weather_app/core/constants/api_constants.dart';
import 'package:weather_app/core/network/api_client.dart';
import 'package:weather_app/features/weather/data/models/forecast_model.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather(String cityName);
  Future<WeatherModel> getCurrentWeatherByCoordinates(double lat, double lon);
  Future<ForecastListModel> getForecast(String cityName);
  Future<ForecastListModel> getForecastByCoordinates(double lat, double lon);
  Future<List<Map<String, dynamic>>> searchCities(String query);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final ApiClient apiClient;

  WeatherRemoteDataSourceImpl(this.apiClient);

  @override
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    final response = await apiClient.get(
      ApiConstants.currentWeather,
      queryParameters: {'q': cityName},
    );
    return WeatherModel.fromJson(response.data);
  }

  @override
  Future<WeatherModel> getCurrentWeatherByCoordinates(
    double lat,
    double lon,
  ) async {
    final response = await apiClient.get(
      ApiConstants.currentWeather,
      queryParameters: {
        'lat': lat,
        'lon': lon,
      },
    );
    return WeatherModel.fromJson(response.data);
  }

  @override
  Future<ForecastListModel> getForecast(String cityName) async {
    final response = await apiClient.get(
      ApiConstants.forecast,
      queryParameters: {'q': cityName},
    );
    return ForecastListModel.fromJson(response.data);
  }

  @override
  Future<ForecastListModel> getForecastByCoordinates(
    double lat,
    double lon,
  ) async {
    final response = await apiClient.get(
      ApiConstants.forecast,
      queryParameters: {
        'lat': lat,
        'lon': lon,
      },
    );
    return ForecastListModel.fromJson(response.data);
  }

  @override
  Future<List<Map<String, dynamic>>> searchCities(String query) async {
    final response = await apiClient.get(
      ApiConstants.geocoding,
      queryParameters: {
        'q': query,
        'limit': 5,
      },
    );
    return List<Map<String, dynamic>>.from(response.data);
  }
}
