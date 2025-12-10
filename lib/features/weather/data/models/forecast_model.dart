import 'package:equatable/equatable.dart';

class ForecastModel extends Equatable {
  final DateTime dateTime;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final int windDeg;
  final int cloudiness;
  final String description;
  final String main;
  final String icon;
  final double? pop; // Probability of precipitation

  const ForecastModel({
    required this.dateTime,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.windDeg,
    required this.cloudiness,
    required this.description,
    required this.main,
    required this.icon,
    this.pop,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      dateTime: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
      ),
      temperature: (json['main']?['temp'] ?? 0).toDouble(),
      feelsLike: (json['main']?['feels_like'] ?? 0).toDouble(),
      tempMin: (json['main']?['temp_min'] ?? 0).toDouble(),
      tempMax: (json['main']?['temp_max'] ?? 0).toDouble(),
      humidity: json['main']?['humidity'] ?? 0,
      pressure: json['main']?['pressure'] ?? 0,
      windSpeed: (json['wind']?['speed'] ?? 0).toDouble(),
      windDeg: json['wind']?['deg'] ?? 0,
      cloudiness: json['clouds']?['all'] ?? 0,
      description: json['weather']?[0]?['description'] ?? '',
      main: json['weather']?[0]?['main'] ?? '',
      icon: json['weather']?[0]?['icon'] ?? '',
      pop: (json['pop'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dt': dateTime.millisecondsSinceEpoch ~/ 1000,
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
      'weather': [
        {'description': description, 'main': main, 'icon': icon}
      ],
      'pop': pop,
    };
  }

  @override
  List<Object?> get props => [
        dateTime,
        temperature,
        description,
        main,
      ];
}

class ForecastListModel extends Equatable {
  final String cityName;
  final String country;
  final List<ForecastModel> forecasts;

  const ForecastListModel({
    required this.cityName,
    required this.country,
    required this.forecasts,
  });

  factory ForecastListModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> list = json['list'] ?? [];
    final forecasts = list.map((e) => ForecastModel.fromJson(e)).toList();

    return ForecastListModel(
      cityName: json['city']?['name'] ?? '',
      country: json['city']?['country'] ?? '',
      forecasts: forecasts,
    );
  }

  @override
  List<Object?> get props => [cityName, country, forecasts];
}
