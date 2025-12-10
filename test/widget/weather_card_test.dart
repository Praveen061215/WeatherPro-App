import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';
import 'package:weather_app/features/weather/presentation/widgets/current_weather_card.dart';

void main() {
  group('CurrentWeatherCard Widget Tests', () {
    testWidgets('should display temperature correctly', (WidgetTester tester) async {
      // Arrange
      final mockWeather = WeatherModel(
        cityName: 'London',
        country: 'GB',
        temperature: 20.0,
        feelsLike: 18.0,
        tempMin: 15.0,
        tempMax: 25.0,
        humidity: 60,
        pressure: 1013,
        windSpeed: 5.0,
        windDeg: 180,
        cloudiness: 40,
        visibility: 10000,
        description: 'clear sky',
        main: 'Clear',
        icon: '01d',
        dateTime: DateTime.now(),
        sunrise: 1234567890,
        sunset: 1234567890,
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CurrentWeatherCard(weather: mockWeather),
          ),
        ),
      );

      // Assert
      expect(find.text('20'), findsOneWidget);
      expect(find.text('CLEAR SKY'), findsOneWidget);
    });

    testWidgets('should display min and max temperatures', (WidgetTester tester) async {
      // Add your test implementation here
    });
  });
}
