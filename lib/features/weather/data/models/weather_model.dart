import 'package:equatable/equatable.dart';

class WeatherModel extends Equatable {
  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final int windDeg;
  final int cloudiness;
  final int visibility;
  final String description;
  final String main;
  final String icon;
  final DateTime dateTime;
  final int sunrise;
  final int sunset;
  final double? lat;
  final double? lon;

  const WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.windDeg,
    required this.cloudiness,
    required this.visibility,
    required this.description,
    required this.main,
    required this.icon,
    required this.dateTime,
    required this.sunrise,
    required this.sunset,
    this.lat,
    this.lon,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'] ?? '',
      country: json['sys']?['country'] ?? '',
      temperature: (json['main']?['temp'] ?? 0).toDouble(),
      feelsLike: (json['main']?['feels_like'] ?? 0).toDouble(),
      tempMin: (json['main']?['temp_min'] ?? 0).toDouble(),
      tempMax: (json['main']?['temp_max'] ?? 0).toDouble(),
      humidity: json['main']?['humidity'] ?? 0,
      pressure: json['main']?['pressure'] ?? 0,
      windSpeed: (json['wind']?['speed'] ?? 0).toDouble(),
      windDeg: json['wind']?['deg'] ?? 0,
      cloudiness: json['clouds']?['all'] ?? 0,
      visibility: json['visibility'] ?? 0,
      description: json['weather']?[0]?['description'] ?? '',
      main: json['weather']?[0]?['main'] ?? '',
      icon: json['weather']?[0]?['icon'] ?? '',
      dateTime: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
      ),
      sunrise: json['sys']?['sunrise'] ?? 0,
      sunset: json['sys']?['sunset'] ?? 0,
      lat: (json['coord']?['lat'] ?? 0).toDouble(),
      lon: (json['coord']?['lon'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': cityName,
      'sys': {'country': country, 'sunrise': sunrise, 'sunset': sunset},
      'main': {
        'temp': temperature,
        'feels_like': feelsLike,
        'temp_min': tempMin,
        'temp_max': tempMax,
        'humidity': humidity,
        'pressure': pressure,
      },
      'wind': {'speed': windSpeed, 'deg': windDeg},
      'clouds': {'all': cloudiness},
      'visibility': visibility,
      'weather': [
        {'description': description, 'main': main, 'icon': icon}
      ],
      'dt': dateTime.millisecondsSinceEpoch ~/ 1000,
      'coord': {'lat': lat, 'lon': lon},
    };
  }

  @override
  List<Object?> get props => [
        cityName,
        country,
        temperature,
        feelsLike,
        humidity,
        pressure,
        windSpeed,
        description,
        dateTime,
      ];
}
