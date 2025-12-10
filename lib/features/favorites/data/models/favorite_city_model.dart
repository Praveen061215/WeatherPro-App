import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';

part 'favorite_city_model.g.dart';

@HiveType(typeId: 0)
class FavoriteCityModel extends Equatable {
  @HiveField(0)
  final String cityName;

  @HiveField(1)
  final String country;

  @HiveField(2)
  final double? lat;

  @HiveField(3)
  final double? lon;

  @HiveField(4)
  final DateTime addedAt;

  const FavoriteCityModel({
    required this.cityName,
    required this.country,
    this.lat,
    this.lon,
    required this.addedAt,
  });

  @override
  List<Object?> get props => [cityName, country, lat, lon, addedAt];

  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'country': country,
      'lat': lat,
      'lon': lon,
      'addedAt': addedAt.toIso8601String(),
    };
  }

  factory FavoriteCityModel.fromJson(Map<String, dynamic> json) {
    return FavoriteCityModel(
      cityName: json['cityName'],
      country: json['country'],
      lat: json['lat'],
      lon: json['lon'],
      addedAt: DateTime.parse(json['addedAt']),
    );
  }
}
