import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/core/utils/date_formatter.dart';
import 'package:weather_app/core/utils/weather_helpers.dart';
import 'package:weather_app/core/widgets/liquid_glass_container.dart';
import 'package:weather_app/features/settings/presentation/providers/settings_provider.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

class WeatherStatsGrid extends StatelessWidget {
  final WeatherModel weather;

  const WeatherStatsGrid({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildStatCard(
          icon: Icons.water_drop,
          label: 'Humidity',
          value: '${weather.humidity}%',
        ),
        _buildStatCard(
          icon: Icons.air,
          label: 'Wind Speed',
          value: '${settings.convertWindSpeed(weather.windSpeed).toStringAsFixed(1)} ${settings.windSpeedUnitDisplay}',
          subtitle: WeatherHelpers.getWindDirection(weather.windDeg.toDouble()),
        ),
        _buildStatCard(
          icon: Icons.compress,
          label: 'Pressure',
          value: '${settings.convertPressure(weather.pressure.toDouble()).toStringAsFixed(0)} ${settings.pressureUnitDisplay}',
        ),
        _buildStatCard(
          icon: Icons.visibility,
          label: 'Visibility',
          value: '${(weather.visibility / 1000).toStringAsFixed(1)} km',
        ),
        _buildStatCard(
          icon: Icons.wb_sunny,
          label: 'Sunrise',
          value: DateFormatter.formatTime(
            DateFormatter.fromUnixTimestamp(weather.sunrise),
          ),
        ),
        _buildStatCard(
          icon: Icons.nights_stay,
          label: 'Sunset',
          value: DateFormatter.formatTime(
            DateFormatter.fromUnixTimestamp(weather.sunset),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    String? subtitle,
  }) {
    // Get color based on stat type
    Color iconColor;
    if (label.contains('Humidity')) {
      iconColor = Colors.blue.shade300;
    } else if (label.contains('Wind')) {
      iconColor = Colors.cyan.shade300;
    } else if (label.contains('Pressure')) {
      iconColor = Colors.purple.shade300;
    } else if (label.contains('Visibility')) {
      iconColor = Colors.teal.shade300;
    } else if (label.contains('Sunrise')) {
      iconColor = Colors.orange.shade300;
    } else {
      iconColor = Colors.indigo.shade300;
    }

    return AnimatedGlassCard(
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon with glow
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconColor.withValues(alpha: 0.2),
              boxShadow: [
                BoxShadow(
                  color: iconColor.withValues(alpha: 0.4),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(height: 6),
          // Label with 3D effect
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 9,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  offset: const Offset(1, 1),
                  blurRadius: 2,
                ),
              ],
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          // Value with 3D effect
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.6),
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
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          // Subtitle
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
