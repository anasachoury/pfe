import 'package:flutter/material.dart';

class Weather {
  final double temperature;
  final double apparentTemperature;
  final int weatherCode;
  final int relativeHumidity;
  final double windSpeed;
  final int pressure;
  final String description;

  Weather({
    required this.temperature,
    required this.apparentTemperature,
    required this.weatherCode,
    required this.relativeHumidity,
    required this.windSpeed,
    required this.pressure,
    required this.description,
  });

  // Helper to get weather description from WMO code
  static String getDescription(int code) {
    switch (code) {
      case 0:
        return 'Ensoleillé';
      case 1:
      case 2:
      case 3:
        return 'Partiellement nuageux';
      case 45:
      case 48:
        return 'Brouillard';
      case 51:
      case 53:
      case 55:
        return 'Bruine';
      case 56:
      case 57:
        return 'Bruine verglaçante';
      case 61:
      case 63:
      case 65:
        return 'Pluie';
      case 66:
      case 67:
        return 'Pluie verglaçante';
      case 71:
      case 73:
      case 75:
        return 'Neige';
      case 77:
        return 'Grains de neige';
      case 80:
      case 81:
      case 82:
        return 'Averses de pluie';
      case 85:
      case 86:
        return 'Averses de neige';
      case 95:
        return 'Orage';
      case 96:
      case 99:
        return 'Orage avec grêle';
      default:
        return 'Inconnu';
    }
  }

  // Helper to get appropriate icon
  static IconData getIcon(int code) {
    switch (code) {
      case 0:
        return Icons.light_mode;
      case 1:
      case 2:
      case 3:
        return Icons.wb_cloudy;
      case 45:
      case 48:
        return Icons.foggy;
      case 51:
      case 53:
      case 55:
      case 56:
      case 57:
      case 61:
      case 63:
      case 65:
      case 66:
      case 67:
      case 80:
      case 81:
      case 82:
        return Icons.water_drop;
      case 71:
      case 73:
      case 75:
      case 77:
      case 85:
      case 86:
        return Icons.ac_unit;
      case 95:
      case 96:
      case 99:
        return Icons.thunderstorm;
      default:
        return Icons.light_mode;
    }
  }

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'];
    return Weather(
      temperature: current['temperature_2m'].toDouble(),
      apparentTemperature: current['apparent_temperature'].toDouble(),
      weatherCode: current['weather_code'],
      relativeHumidity: current['relative_humidity_2m'],
      windSpeed: current['wind_speed_10m'].toDouble(),
      pressure: current['surface_pressure'].round(),
      description: getDescription(current['weather_code']),
    );
  }
}

class ForecastDay {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final int weatherCode;
  final String description;
  final IconData icon;

  ForecastDay({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
    required this.description,
    required this.icon,
  });
}

class WeatherForecast {
  final Weather current;
  final List<ForecastDay> daily;

  WeatherForecast({
    required this.current,
    required this.daily,
  });

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    final current = Weather.fromJson(json);

    final dailyData = json['daily'];
    final List<ForecastDay> daily = [];

    for (int i = 0; i < 7; i++) {
      final date = DateTime.parse(dailyData['time'][i]);
      final maxTemp = dailyData['temperature_2m_max'][i].toDouble();
      final minTemp = dailyData['temperature_2m_min'][i].toDouble();
      final code = dailyData['weather_code'][i];

      daily.add(ForecastDay(
        date: date,
        maxTemp: maxTemp,
        minTemp: minTemp,
        weatherCode: code,
        description: Weather.getDescription(code),
        icon: Weather.getIcon(code),
      ));
    }

    return WeatherForecast(
      current: current,
      daily: daily,
    );
  }
}
