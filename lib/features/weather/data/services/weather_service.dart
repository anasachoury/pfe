import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String baseUrl = 'https://api.open-meteo.com/v1';

  // Default to Kebili, Tunisia coordinates
  static const double defaultLat = 33.7044;
  static const double defaultLon = 8.9690;

  Future<WeatherForecast> fetchWeather({
    double lat = defaultLat,
    double lon = defaultLon,
  }) async {
    final url = Uri.parse('$baseUrl/forecast').replace(
      queryParameters: {
        'latitude': lat.toString(),
        'longitude': lon.toString(),
        'current': [
          'temperature_2m',
          'relative_humidity_2m',
          'apparent_temperature',
          'weather_code',
          'wind_speed_10m',
          'surface_pressure',
        ].join(','),
        'daily': [
          'weather_code',
          'temperature_2m_max',
          'temperature_2m_min',
        ].join(','),
        'timezone': 'auto',
        'forecast_days': '7',
      },
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return WeatherForecast.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather: ${response.statusCode}');
    }
  }
}
