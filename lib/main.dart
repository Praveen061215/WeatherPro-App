import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:weather_app/app/app.dart';
import 'package:weather_app/core/network/api_client.dart';
import 'package:weather_app/core/network/network_info.dart';
import 'package:weather_app/features/favorites/data/datasources/favorites_local_datasource.dart';
import 'package:weather_app/features/favorites/data/models/favorite_city_model.dart';
import 'package:weather_app/features/favorites/presentation/providers/favorites_provider.dart';
import 'package:weather_app/features/search/presentation/providers/search_provider.dart';
import 'package:weather_app/features/settings/presentation/providers/settings_provider.dart';
import 'package:weather_app/features/weather/data/datasources/weather_local_datasource.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_datasource.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/presentation/providers/weather_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(FavoriteCityModelAdapter());
  
  // Initialize SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  
  // Initialize dependencies
  final apiClient = ApiClient();
  final connectivity = Connectivity();
  final networkInfo = NetworkInfoImpl(connectivity);
  
  // Data sources
  final weatherRemoteDataSource = WeatherRemoteDataSourceImpl(apiClient);
  final weatherLocalDataSource = WeatherLocalDataSourceImpl(sharedPreferences);
  final favoritesLocalDataSource = FavoritesLocalDataSourceImpl();
  
  // Repository
  final weatherRepository = WeatherRepositoryImpl(
    remoteDataSource: weatherRemoteDataSource,
    localDataSource: weatherLocalDataSource,
    networkInfo: networkInfo,
  );
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WeatherProvider(weatherRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(favoritesLocalDataSource),
        ),
        ChangeNotifierProvider(
          create: (_) => SearchProvider(weatherRepository, sharedPreferences),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(sharedPreferences),
        ),
      ],
      child: const WeatherApp(),
    ),
  );
}
