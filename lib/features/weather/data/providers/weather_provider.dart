import 'package:flutter/foundation.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherService _weatherService;
  WeatherForecast? _forecast;
  bool _isLoading = false;
  String? _errorMessage;

  WeatherProvider({WeatherService? weatherService})
      : _weatherService = weatherService ?? WeatherService();

  WeatherForecast? get forecast => _forecast;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchWeather({double? lat, double? lon}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _forecast = await _weatherService.fetchWeather(
        lat: lat ?? WeatherService.defaultLat,
        lon: lon ?? WeatherService.defaultLon,
      );
    } catch (e) {
      _errorMessage = e.toString();
      if (kDebugMode) {
        print('Error fetching weather: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
