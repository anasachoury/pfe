import 'package:flutter/foundation.dart';
import '../models/sensor_reading_model.dart';
import '../../../../core/services/api_service.dart';

class HomeProvider with ChangeNotifier {
  final ApiService apiService;
  SensorReading? _latestReading;
  List<SensorReading>? _historicalReadings;
  bool _isLoading = false;
  String? _errorMessage;

  HomeProvider({required this.apiService});

  SensorReading? get latestReading => _latestReading;
  List<SensorReading>? get historicalReadings => _historicalReadings;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchLatestSensorData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _latestReading = await apiService.getLatestSensorData();
    } catch (e) {
      _errorMessage = e.toString();
      if (kDebugMode) {
        print('Error fetching latest sensor data: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchSensorHistory({int limit = 50}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _historicalReadings = await apiService.getSensorHistory(limit: limit);
    } catch (e) {
      _errorMessage = e.toString();
      if (kDebugMode) {
        print('Error fetching sensor history: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
