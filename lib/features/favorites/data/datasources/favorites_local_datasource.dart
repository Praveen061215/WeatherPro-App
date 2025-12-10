import 'package:hive/hive.dart';
import 'package:weather_app/features/favorites/data/models/favorite_city_model.dart';

abstract class FavoritesLocalDataSource {
  Future<List<FavoriteCityModel>> getFavorites();
  Future<void> addFavorite(FavoriteCityModel city);
  Future<void> removeFavorite(String cityName);
  Future<bool> isFavorite(String cityName);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  static const String favoritesBoxName = 'favorites';

  @override
  Future<List<FavoriteCityModel>> getFavorites() async {
    final box = await Hive.openBox<FavoriteCityModel>(favoritesBoxName);
    return box.values.toList();
  }

  @override
  Future<void> addFavorite(FavoriteCityModel city) async {
    final box = await Hive.openBox<FavoriteCityModel>(favoritesBoxName);
    await box.put(city.cityName, city);
  }

  @override
  Future<void> removeFavorite(String cityName) async {
    final box = await Hive.openBox<FavoriteCityModel>(favoritesBoxName);
    await box.delete(cityName);
  }

  @override
  Future<bool> isFavorite(String cityName) async {
    final box = await Hive.openBox<FavoriteCityModel>(favoritesBoxName);
    return box.containsKey(cityName);
  }
}
