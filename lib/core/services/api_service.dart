import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/api_constants.dart';
import '../../features/auth/data/models/user_model.dart';
import '../../features/home/data/models/sensor_reading_model.dart';

class ApiService {
  final http.Client client;
  String? _token;
  
  // Use mock data for testing without backend
  final bool useMockData = true;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    _token = token;
  }

  Future<void> _clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    _token = null;
  }

  Map<String, String> _getHeaders({bool includeAuth = true}) {
    final headers = {
      'Content-Type': 'application/json',
    };
    if (includeAuth && _token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // Auth endpoints
  Future<AuthResponse> register(String name, String email, String password) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));
      final mockResponse = AuthResponse(
        token: 'mock_jwt_token',
        user: User(id: '1', name: name, email: email),
      );
      await _saveToken(mockResponse.token);
      return mockResponse;
    }

    final response = await client.post(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.register}'),
      headers: _getHeaders(includeAuth: false),
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final authResponse = AuthResponse.fromJson(jsonDecode(response.body));
      await _saveToken(authResponse.token);
      return authResponse;
    } else {
      throw Exception('Failed to register: ${response.body}');
    }
  }

  Future<AuthResponse> login(String email, String password) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));
      // You can use any credentials to login in mock mode
      final mockResponse = AuthResponse(
        token: 'mock_jwt_token',
        user: User(id: '1', name: 'Demo User', email: email),
      );
      await _saveToken(mockResponse.token);
      return mockResponse;
    }

    final response = await client.post(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.login}'),
      headers: _getHeaders(includeAuth: false),
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final authResponse = AuthResponse.fromJson(jsonDecode(response.body));
      await _saveToken(authResponse.token);
      return authResponse;
    } else {
      throw Exception('Failed to login: ${response.body}');
    }
  }

  Future<User> getMe() async {
    if (useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (_token != null) {
        return User(id: '1', name: 'Demo User', email: 'demo@agripulse.fr');
      } else {
        throw Exception('No token found');
      }
    }

    final response = await client.get(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.me}'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to get user: ${response.body}');
    }
  }

  Future<void> logout() async {
    await _clearToken();
  }

  // Sensor endpoints
  Future<SensorReading> getLatestSensorData() async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));
      return SensorReading(
        id: 'mock_1',
        timestamp: DateTime.now(),
        soil: SoilData(moisture: 58.1, temperature: 22.5, pH: 6.5, ec: 1.2),
        environment: EnvironmentData(
            temperature: 31.2,
            humidity: 49,
            pressure: 1014,
            lightIntensity: 8000,
            uvIndex: 5),
        water: WaterData(tankLevel: 50, flowRate: 2.5, pH: 7.0, tds: 300),
        plant: PlantData(
            height: 120,
            canopyTemperature: 28.0,
            chlorophyllIndex: 45,
            leafWetness: 10),
        pests: PestsData(movementDetected: false, imageCaptureUrl: null),
      );
    }

    final response = await client.get(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.sensorsLatest}'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return SensorReading.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to get sensor data: ${response.body}');
    }
  }

  Future<List<SensorReading>> getSensorHistory({int limit = 50}) async {
    if (useMockData) {
      await Future.delayed(const Duration(seconds: 1));
      return List.generate(
        limit,
        (index) => SensorReading(
          id: 'mock_$index',
          timestamp: DateTime.now().subtract(Duration(hours: index)),
          soil: SoilData(
              moisture: 58.1 - (index * 0.1),
              temperature: 22.5,
              pH: 6.5,
              ec: 1.2),
          environment: EnvironmentData(
              temperature: 31.2 - (index * 0.2),
              humidity: 49 + index,
              pressure: 1014,
              lightIntensity: 8000,
              uvIndex: 5),
          water: WaterData(tankLevel: 50, flowRate: 2.5, pH: 7.0, tds: 300),
          plant: PlantData(
              height: 120,
              canopyTemperature: 28.0,
              chlorophyllIndex: 45,
              leafWetness: 10),
          pests: PestsData(movementDetected: false, imageCaptureUrl: null),
        ),
      );
    }

    final response = await client.get(
      Uri.parse('${ApiConstants.baseUrl}${ApiConstants.sensorsHistory}?limit=$limit'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => SensorReading.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get sensor history: ${response.body}');
    }
  }
}
