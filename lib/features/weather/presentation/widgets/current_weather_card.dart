import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/core/utils/weather_background.dart';
import 'package:weather_app/core/widgets/liquid_glass_container.dart';
import 'package:weather_app/features/settings/presentation/providers/settings_provider.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

class CurrentWeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const CurrentWeatherCard({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final weatherIcon = WeatherBackground.getWeatherIcon(weather.description);
    final accentColor = WeatherBackground.getAccentColor(weather.description);
    final settings = context.watch<SettingsProvider>();

    return LiquidGlassContainer(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          // Weather Icon with glow effect
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: accentColor.withValues(alpha: 0.5),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Icon(
              weatherIcon,
              size: 80,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          // Weather Description with 3D effect
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              weather.description.toUpperCase(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 3,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    offset: const Offset(1, 1),
                    blurRadius: 3,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          // Temperature Display
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Temperature with 3D effect (no animation)
              Text(
                settings.convertTemperature(weather.temperature).round().toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 120,
                  fontWeight: FontWeight.w200,
                  height: 1,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.7),
                      offset: const Offset(3, 3),
                      blurRadius: 6,
                    ),
                    Shadow(
                      color: accentColor.withValues(alpha: 0.4),
                      offset: const Offset(-2, -2),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              Text(
                settings.temperatureUnitDisplay,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 60,
                  fontWeight: FontWeight.w200,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.7),
                      offset: const Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Feels Like
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.thermostat,
                color: Colors.white.withValues(alpha: 0.7),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Feels like ${settings.convertTemperature(weather.feelsLike).round()}${settings.temperatureUnitDisplay}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.6),
                      offset: const Offset(1, 1),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Min/Max Temperature
          LiquidGlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            borderRadius: 20,
            opacity: 0.2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMinMaxTemp(
                  'Min',
                  settings.convertTemperature(weather.tempMin).round(),
                  Icons.arrow_downward_rounded,
                  Colors.blue.shade200,
                  settings.temperatureUnitDisplay,
                ),
                Container(
                  width: 2,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withValues(alpha: 0.1),
                        Colors.white.withValues(alpha: 0.4),
                        Colors.white.withValues(alpha: 0.1),
                      ],
                    ),
                  ),
                ),
                _buildMinMaxTemp(
                  'Max',
                  settings.convertTemperature(weather.tempMax).round(),
                  Icons.arrow_upward_rounded,
                  Colors.orange.shade200,
                  settings.temperatureUnitDisplay,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMinMaxTemp(String label, int temp, IconData icon, Color iconColor, String unit) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.5),
                offset: const Offset(1, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '$temp$unit',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w600,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.7),
                offset: const Offset(2, 2),
                blurRadius: 4,
              ),
              Shadow(
                color: iconColor.withValues(alpha: 0.3),
                offset: const Offset(-1, -1),
                blurRadius: 4,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
