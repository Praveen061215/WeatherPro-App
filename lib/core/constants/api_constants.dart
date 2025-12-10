class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  
  // API Key - Replace 'YOUR_API_KEY_HERE' with your actual OpenWeatherMap API key
  static const String apiKey = String.fromEnvironment(
    'OWM_API_KEY',
    defaultValue: '69d68834eba5faac114e4df60224d1ad', // WORKS
  );
  
  // Endpoints
  static const String currentWeather = '/weather';
  static const String forecast = '/forecast';
  static const String oneCall = '/onecall';
  static const String airPollution = '/air_pollution';
  static const String geocoding = 'https://api.openweathermap.org/geo/1.0/direct';
  
  // Parameters
  static const String units = 'metric'; // or 'imperial'
  static const String language = 'en';
  
  // Timeout
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
