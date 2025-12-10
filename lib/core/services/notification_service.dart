import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static bool _initialized = false;

  /// Initialize notification service
  static Future<void> initialize() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        // Handle notification tap
      },
    );

    _initialized = true;
  }

  /// Request notification permissions
  static Future<bool> requestPermissions() async {
    final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    
    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      return granted ?? false;
    }

    final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    
    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return granted ?? false;
    }

    return true;
  }

  /// Send a simple notification
  static Future<void> sendNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'weather_alerts',
      'Weather Alerts',
      channelDescription: 'Notifications for weather conditions and alerts',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch % 100000,
      title,
      body,
      details,
      payload: payload,
    );
  }

  /// Check weather conditions and send alerts
  static Future<void> checkWeatherAlerts(WeatherModel weather) async {
    // Extreme temperature alerts
    if (weather.temperature > 40) {
      await sendNotification(
        title: '🔥 Extreme Heat Warning',
        body: 'Temperature is ${weather.temperature.round()}°C! Stay hydrated and avoid sun.',
      );
    } else if (weather.temperature < 0) {
      await sendNotification(
        title: '❄️ Freezing Temperature',
        body: 'Temperature is ${weather.temperature.round()}°C! Dress warmly.',
      );
    }

    // High wind alerts
    if (weather.windSpeed > 50) {
      await sendNotification(
        title: '💨 High Wind Alert',
        body: 'Wind speed is ${weather.windSpeed.round()} m/s! Be cautious outdoors.',
      );
    }

    // Low pressure (storm warning)
    if (weather.pressure < 1000) {
      await sendNotification(
        title: '⛈️ Storm Warning',
        body: 'Low pressure detected (${weather.pressure} hPa). Storm possible.',
      );
    }

    // Heavy rain alert
    if (weather.description.toLowerCase().contains('heavy rain') ||
        weather.description.toLowerCase().contains('thunderstorm')) {
      await sendNotification(
        title: '🌧️ Heavy Rain Alert',
        body: '${weather.description}. Don\'t forget your umbrella!',
      );
    }

    // Poor visibility
    if (weather.visibility < 1000) {
      await sendNotification(
        title: '🌫️ Poor Visibility',
        body: 'Visibility is only ${(weather.visibility / 1000).toStringAsFixed(1)} km. Drive carefully.',
      );
    }

    // High humidity
    if (weather.humidity > 85) {
      await sendNotification(
        title: '💧 High Humidity',
        body: 'Humidity is ${weather.humidity}%. It may feel uncomfortable.',
      );
    }
  }

  /// Send daily weather summary
  static Future<void> sendDailySummary(WeatherModel weather) async {
    final temp = weather.temperature.round();
    final feelsLike = weather.feelsLike.round();
    final emoji = _getWeatherEmoji(weather.description);

    await sendNotification(
      title: '$emoji Today\'s Weather',
      body: '$temp°C (feels like $feelsLike°C)\n'
          '${weather.description}\n'
          'Wind: ${weather.windSpeed.round()} m/s | Humidity: ${weather.humidity}%',
    );
  }

  /// Send weather update notification
  static Future<void> sendWeatherUpdate(WeatherModel weather, String cityName) async {
    final temp = weather.temperature.round();
    final emoji = _getWeatherEmoji(weather.description);

    await sendNotification(
      title: '$emoji Weather in $cityName',
      body: '$temp°C - ${weather.description}',
    );
  }

  /// Get weather emoji based on description
  static String _getWeatherEmoji(String description) {
    final desc = description.toLowerCase();
    
    if (desc.contains('clear')) return '☀️';
    if (desc.contains('cloud')) return '☁️';
    if (desc.contains('rain')) return '🌧️';
    if (desc.contains('thunder')) return '⛈️';
    if (desc.contains('snow')) return '❄️';
    if (desc.contains('mist') || desc.contains('fog')) return '🌫️';
    if (desc.contains('wind')) return '💨';
    
    return '🌤️';
  }

  /// Cancel all notifications
  static Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }

  /// Cancel specific notification
  static Future<void> cancel(int id) async {
    await _notifications.cancel(id);
  }
}
