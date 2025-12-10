import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';

class SearchProvider extends ChangeNotifier {
  final WeatherRepository weatherRepository;
  final SharedPreferences prefs;

  SearchProvider(this.weatherRepository, this.prefs) {
    _loadRecentSearches();
  }

  List<Map<String, dynamic>> _searchResults = [];
  List<Map<String, dynamic>> get searchResults => _searchResults;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<String> _recentSearches = [];
  List<String> get recentSearches => _recentSearches;

  // Load recent searches from SharedPreferences
  void _loadRecentSearches() {
    _recentSearches = prefs.getStringList('recent_searches') ?? [];
    notifyListeners();
  }

  // Save recent searches to SharedPreferences
  Future<void> _saveRecentSearches() async {
    await prefs.setStringList('recent_searches', _recentSearches);
  }

  Future<void> searchCities(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await weatherRepository.searchCities(query);

    result.fold(
      (failure) {
        _errorMessage = failure.message;
        _searchResults = [];
      },
      (cities) {
        _searchResults = cities;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addToRecentSearches(String cityName) async {
    // Remove if already exists to move it to top
    _recentSearches.remove(cityName);
    // Add to beginning
    _recentSearches.insert(0, cityName);
    // Keep only last 20 searches
    if (_recentSearches.length > 20) {
      _recentSearches = _recentSearches.sublist(0, 20);
    }
    await _saveRecentSearches();
    notifyListeners();
  }

  Future<void> clearRecentSearches() async {
    _recentSearches.clear();
    await _saveRecentSearches();
    notifyListeners();
  }

  Future<void> removeFromRecentSearches(String cityName) async {
    _recentSearches.remove(cityName);
    await _saveRecentSearches();
    notifyListeners();
  }

  void clearResults() {
    _searchResults = [];
    _errorMessage = null;
    notifyListeners();
  }
}
