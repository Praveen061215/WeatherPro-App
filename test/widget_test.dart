// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/app/app.dart';
import 'package:weather_app/core/network/api_client.dart';
import 'package:weather_app/core/network/network_info.dart';
import 'package:weather_app/features/favorites/data/datasources/favorites_local_datasource.dart';
import 'package:weather_app/features/favorites/presentation/providers/favorites_provider.dart';
import 'package:weather_app/features/search/presentation/providers/search_provider.dart';
import 'package:weather_app/features/weather/data/datasources/weather_local_datasource.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_datasource.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/presentation/providers/weather_provider.dart';

void main() {
  testWidgets('WeatherApp smoke test', (WidgetTester tester) async {
    // Initialize test dependencies
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();
    
    final apiClient = ApiClient();
    final connectivity = Connectivity();
    final networkInfo = NetworkInfoImpl(connectivity);
    
    final weatherRemoteDataSource = WeatherRemoteDataSourceImpl(apiClient);
    final weatherLocalDataSource = WeatherLocalDataSourceImpl(sharedPreferences);
    final favoritesLocalDataSource = FavoritesLocalDataSourceImpl();
    
    final weatherRepository = WeatherRepositoryImpl(
      remoteDataSource: weatherRemoteDataSource,
      localDataSource: weatherLocalDataSource,
      networkInfo: networkInfo,
    );

    // Build our app and trigger a frame.
    await tester.pumpWidget(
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
        ],
        child: const WeatherApp(),
      ),
    );

    // Verify that the app builds successfully
    await tester.pumpAndSettle();
    
    // Verify bottom navigation is present
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    
    // Verify navigation items exist
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
