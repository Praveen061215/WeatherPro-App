import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/core/utils/date_formatter.dart';
import 'package:weather_app/core/utils/weather_helpers.dart';
import 'package:weather_app/core/widgets/glassmorphic_container.dart';
import 'package:weather_app/features/settings/presentation/providers/settings_provider.dart';
import 'package:weather_app/features/weather/data/models/forecast_model.dart';

class WeeklyForecastCard extends StatelessWidget {
  final List<ForecastModel> forecasts;

  const WeeklyForecastCard({
    super.key,
    required this.forecasts,
  });

  @override
  Widget build(BuildContext context) {
    // Group forecasts by day and get daily min/max
    final dailyForecasts = _groupForecastsByDay(forecasts);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '7-Day Forecast',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        GlassmorphicContainer(
          padding: const EdgeInsets.all(16),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dailyForecasts.length > 7 ? 7 : dailyForecasts.length,
            separatorBuilder: (context, index) => Divider(
              color: Colors.white.withValues(alpha: 0.2),
              height: 24,
            ),
            itemBuilder: (context, index) {
              final daily = dailyForecasts[index];
              return _buildDailyRow(daily);
            },
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _groupForecastsByDay(
    List<ForecastModel> forecasts,
  ) {
    final Map<String, List<ForecastModel>> grouped = {};

    for (var forecast in forecasts) {
      final dateKey = DateFormatter.formatDate(forecast.dateTime);
      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(forecast);
    }

    return grouped.entries.map((entry) {
      final dayForecasts = entry.value;
      final temps = dayForecasts.map((f) => f.temperature).toList();
      final maxTemp = temps.reduce((a, b) => a > b ? a : b);
      final minTemp = temps.reduce((a, b) => a < b ? a : b);

      return {
        'date': dayForecasts.first.dateTime,
        'maxTemp': maxTemp,
        'minTemp': minTemp,
        'main': dayForecasts.first.main,
        'description': dayForecasts.first.description,
      };
    }).toList();
  }

  Widget _buildDailyRow(Map<String, dynamic> daily) {
    final date = daily['date'] as DateTime;
    final isToday = DateFormatter.formatDate(date) ==
        DateFormatter.formatDate(DateTime.now());

    return Consumer<SettingsProvider>(
      builder: (context, settings, child) => Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              isToday ? 'Today' : DateFormatter.formatShortDayName(date),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              WeatherHelpers.getWeatherIcon(daily['main']),
              style: const TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${settings.convertTemperature(daily['minTemp'] as double).round()}°',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.withValues(alpha: 0.5),
                        Colors.orange.withValues(alpha: 0.5),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${settings.convertTemperature(daily['maxTemp'] as double).round()}°',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
