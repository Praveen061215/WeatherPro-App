import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/core/constants/app_colors.dart';
import 'package:weather_app/core/constants/app_strings.dart';
import 'package:weather_app/core/widgets/glassmorphic_container.dart';
import 'package:weather_app/features/settings/presentation/providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF87CEEB), Color(0xFFB0E0E6)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  AppStrings.settings,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: Consumer<SettingsProvider>(
                  builder: (context, settings, child) {
                    return ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        GlassmorphicContainer(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              _buildSettingItem(
                                icon: Icons.thermostat,
                                title: AppStrings.temperatureUnit,
                                subtitle: settings.temperatureUnit == 'celsius'
                                    ? AppStrings.celsius
                                    : AppStrings.fahrenheit,
                                onTap: () => _showTemperatureUnitDialog(context, settings),
                              ),
                              Divider(color: Colors.white.withValues(alpha: 0.2)),
                              _buildSettingItem(
                                icon: Icons.air,
                                title: AppStrings.windSpeedUnit,
                                subtitle: settings.windSpeedUnitDisplay,
                                onTap: () => _showWindSpeedUnitDialog(context, settings),
                              ),
                              Divider(color: Colors.white.withValues(alpha: 0.2)),
                              _buildSettingItem(
                                icon: Icons.compress,
                                title: AppStrings.pressureUnit,
                                subtitle: settings.pressureUnitDisplay,
                                onTap: () => _showPressureUnitDialog(context, settings),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        GlassmorphicContainer(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              _buildSettingItem(
                                icon: Icons.notifications,
                                title: AppStrings.notifications,
                                subtitle: 'Get weather alerts',
                                trailing: Switch(
                                  value: settings.notificationsEnabled,
                                  onChanged: (value) {
                                    settings.setNotificationsEnabled(value);
                                  },
                                  activeThumbColor: AppColors.primary,
                                ),
                                onTap: () {},
                              ),
                              Divider(color: Colors.white.withValues(alpha: 0.2)),
                              _buildSettingItem(
                                icon: Icons.wb_sunny,
                                title: 'Daily Forecast',
                                subtitle: 'Show daily forecast',
                                trailing: Switch(
                                  value: settings.dailyForecastEnabled,
                                  onChanged: (value) {
                                    settings.setDailyForecastEnabled(value);
                                  },
                                  activeThumbColor: AppColors.primary,
                                ),
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 16),
                    GlassmorphicContainer(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _buildSettingItem(
                            icon: Icons.info,
                            title: AppStrings.about,
                            subtitle: 'Version 1.0.0',
                            onTap: () {
                              _showAboutDialog(context);
                            },
                          ),
                        ],
                      ),
                    ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showTemperatureUnitDialog(BuildContext context, SettingsProvider settings) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.dark,
        title: const Text('Temperature Unit', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Celsius (°C)', style: TextStyle(color: Colors.white)),
              value: 'celsius',
              groupValue: settings.temperatureUnit,
              onChanged: (value) {
                settings.setTemperatureUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
            RadioListTile<String>(
              title: const Text('Fahrenheit (°F)', style: TextStyle(color: Colors.white)),
              value: 'fahrenheit',
              groupValue: settings.temperatureUnit,
              onChanged: (value) {
                settings.setTemperatureUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _showWindSpeedUnitDialog(BuildContext context, SettingsProvider settings) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.dark,
        title: const Text('Wind Speed Unit', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('m/s', style: TextStyle(color: Colors.white)),
              value: 'ms',
              groupValue: settings.windSpeedUnit,
              onChanged: (value) {
                settings.setWindSpeedUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
            RadioListTile<String>(
              title: const Text('km/h', style: TextStyle(color: Colors.white)),
              value: 'kmh',
              groupValue: settings.windSpeedUnit,
              onChanged: (value) {
                settings.setWindSpeedUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
            RadioListTile<String>(
              title: const Text('mph', style: TextStyle(color: Colors.white)),
              value: 'mph',
              groupValue: settings.windSpeedUnit,
              onChanged: (value) {
                settings.setWindSpeedUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _showPressureUnitDialog(BuildContext context, SettingsProvider settings) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.dark,
        title: const Text('Pressure Unit', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('hPa', style: TextStyle(color: Colors.white)),
              value: 'hpa',
              groupValue: settings.pressureUnit,
              onChanged: (value) {
                settings.setPressureUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
            RadioListTile<String>(
              title: const Text('mmHg', style: TextStyle(color: Colors.white)),
              value: 'mmhg',
              groupValue: settings.pressureUnit,
              onChanged: (value) {
                settings.setPressureUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
            RadioListTile<String>(
              title: const Text('inHg', style: TextStyle(color: Colors.white)),
              value: 'inhg',
              groupValue: settings.pressureUnit,
              onChanged: (value) {
                settings.setPressureUnit(value!);
                Navigator.pop(context);
              },
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.white, size: 28),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.7),
          fontSize: 14,
        ),
      ),
      trailing: trailing ??
          const Icon(
            Icons.arrow_forward_ios,
            color: Colors.white,
            size: 16,
          ),
      onTap: onTap,
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.dark,
        title: const Text(
          AppStrings.appName,
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'A premium weather application built with Flutter.\n\n'
          'Features:\n'
          '• Current weather conditions\n'
          '• Hourly & weekly forecasts\n'
          '• Favorite cities\n'
          '• City search\n'
          '• Beautiful UI with glassmorphism\n\n'
          'Version 1.0.0',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
