import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../../../../core/services/api_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService apiService;
  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  AuthProvider({required this.apiService});

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  Future<void> initialize() async {
    await apiService.init();
    try {
      _user = await apiService.getMe();
    } catch (e) {
      if (kDebugMode) {
        print('No authenticated user: $e');
      }
    }
    notifyListeners();
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final authResponse = await apiService.register(name, email, password);
      _user = authResponse.user;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final authResponse = await apiService.login(email, password);
      _user = authResponse.user;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await apiService.logout();
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
