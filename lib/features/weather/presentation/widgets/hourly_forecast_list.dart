import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/core/utils/date_formatter.dart';
import 'package:weather_app/core/utils/weather_helpers.dart';
import 'package:weather_app/core/widgets/glassmorphic_container.dart';
import 'package:weather_app/features/settings/presentation/providers/settings_provider.dart';
import 'package:weather_app/features/weather/data/models/forecast_model.dart';

class HourlyForecastList extends StatelessWidget {
  final List<ForecastModel> forecasts;

  const HourlyForecastList({
    super.key,
    required this.forecasts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'Hourly Forecast',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            itemCount: forecasts.length,
            itemBuilder: (context, index) {
              final forecast = forecasts[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _buildHourlyCard(forecast),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHourlyCard(ForecastModel forecast) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) => GlassmorphicContainer(
        width: 95,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              DateFormatter.formatTime(forecast.dateTime),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              WeatherHelpers.getWeatherIcon(forecast.main),
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 4),
            Text(
              '${settings.convertTemperature(forecast.temperature).round()}${settings.temperatureUnitDisplay}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (forecast.pop != null && forecast.pop! > 0) ...[
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.water_drop,
                    color: Colors.lightBlueAccent,
                    size: 10,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    '${(forecast.pop! * 100).round()}%',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
