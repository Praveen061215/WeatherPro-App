import 'package:flutter/material.dart';
import 'package:weather_app/features/favorites/data/datasources/favorites_local_datasource.dart';
import 'package:weather_app/features/favorites/data/models/favorite_city_model.dart';

class FavoritesProvider extends ChangeNotifier {
  final FavoritesLocalDataSource localDataSource;

  FavoritesProvider(this.localDataSource) {
    loadFavorites();
  }

  List<FavoriteCityModel> _favorites = [];
  List<FavoriteCityModel> get favorites => _favorites;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    try {
      _favorites = await localDataSource.getFavorites();
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addFavorite(FavoriteCityModel city) async {
    try {
      await localDataSource.addFavorite(city);
      await loadFavorites();
    } catch (e) {
      debugPrint('Error adding favorite: $e');
    }
  }

  Future<void> removeFavorite(String cityName) async {
    try {
      await localDataSource.removeFavorite(cityName);
      await loadFavorites();
    } catch (e) {
      debugPrint('Error removing favorite: $e');
    }
  }

  Future<bool> isFavorite(String cityName) async {
    try {
      return await localDataSource.isFavorite(cityName);
    } catch (e) {
      debugPrint('Error checking favorite: $e');
      return false;
    }
  }

  Future<void> toggleFavorite(FavoriteCityModel city) async {
    final isFav = await isFavorite(city.cityName);
    if (isFav) {
      await removeFavorite(city.cityName);
    } else {
      await addFavorite(city);
    }
  }
}
