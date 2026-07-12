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

  // ── Derived alert helpers ──────────────────────────────────────────────────

  /// Active alert list derived from the latest reading.
  List<SensorAlert> get activeAlerts {
    final r = _latestReading;
    if (r == null) return [];
    final alerts = <SensorAlert>[];

    if (r.water.pH < 6.0) {
      alerts.add(SensorAlert(
        severity: AlertSeverity.critical,
        title: 'pH bas Zone B',
        detailText: 'pH actuel',
        detailValue: r.water.pH.toStringAsFixed(1),
        detailUnit: ' (Seuil: 6.0)',
        icon: SensorAlertIcon.science,
      ));
    }

    if (r.environment.temperature > 33.0) {
      alerts.add(SensorAlert(
        severity: AlertSeverity.warning,
        title: 'Température élevée',
        detailText: 'Température',
        detailValue: r.environment.temperature.toStringAsFixed(1),
        detailUnit: '°C',
        icon: SensorAlertIcon.thermostat,
      ));
    }

    if (r.water.tankLevel < 20) {
      alerts.add(SensorAlert(
        severity: AlertSeverity.warning,
        title: 'Réservoir bas',
        detailText: 'Niveau',
        detailValue: '${r.water.tankLevel}',
        detailUnit: '% (Seuil: 20%)',
        icon: SensorAlertIcon.water,
      ));
    }

    if (r.plant.chlorophyllIndex < 35) {
      alerts.add(SensorAlert(
        severity: AlertSeverity.warning,
        title: 'Chlorophylle faible',
        detailText: 'Index chlorophylle',
        detailValue: r.plant.chlorophyllIndex.toStringAsFixed(1),
        detailUnit: ' (Seuil: 35)',
        icon: SensorAlertIcon.eco,
      ));
    }

    return alerts;
  }

  bool get tankLow => (_latestReading?.water.tankLevel ?? 100) < 30;
  bool get phWarning {
    final ph = _latestReading?.water.pH;
    return ph != null && (ph < 6.5 || ph > 7.5);
  }

  // ── Data fetch ─────────────────────────────────────────────────────────────

  /// Fetches latest sensor data AND history in one shot.
  Future<void> fetchAll() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        apiService.getLatestSensorData(),
        apiService.getSensorHistory(limit: 7),
      ]);
      _latestReading = results[0] as SensorReading;
      _historicalReadings = results[1] as List<SensorReading>;
    } catch (e) {
      _errorMessage = e.toString();
      if (kDebugMode) print('HomeProvider.fetchAll error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchLatestSensorData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _latestReading = await apiService.getLatestSensorData();
    } catch (e) {
      _errorMessage = e.toString();
      if (kDebugMode) print('Error fetching latest sensor data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchSensorHistory({int limit = 7}) async {
    try {
      _historicalReadings = await apiService.getSensorHistory(limit: limit);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) print('Error fetching sensor history: $e');
    }
  }
}

// ── Alert domain models ──────────────────────────────────────────────────────

enum AlertSeverity { critical, warning }

enum SensorAlertIcon { science, thermostat, water, eco }

class SensorAlert {
  final AlertSeverity severity;
  final String title;
  final String detailText;
  final String detailValue;
  final String detailUnit;
  final SensorAlertIcon icon;

  const SensorAlert({
    required this.severity,
    required this.title,
    required this.detailText,
    required this.detailValue,
    required this.detailUnit,
    required this.icon,
  });
}
