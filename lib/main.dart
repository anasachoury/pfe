import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/services/api_service.dart';
import 'features/auth/data/providers/auth_provider.dart';
import 'features/home/data/providers/home_provider.dart';
import 'features/weather/data/providers/weather_provider.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'core/screens/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final apiService = ApiService();
  await apiService.init();
  final authProvider = AuthProvider(apiService: apiService);
  await authProvider.initialize();
  final homeProvider = HomeProvider(apiService: apiService);
  final weatherProvider = WeatherProvider();
  runApp(MyApp(
    authProvider: authProvider,
    homeProvider: homeProvider,
    weatherProvider: weatherProvider,
  ));
}

class MyApp extends StatelessWidget {
  final AuthProvider authProvider;
  final HomeProvider homeProvider;
  final WeatherProvider weatherProvider;

  const MyApp({
    super.key,
    required this.authProvider,
    required this.homeProvider,
    required this.weatherProvider,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: homeProvider),
        ChangeNotifierProvider.value(value: weatherProvider),
      ],
      child: MaterialApp(
        title: 'AgriPulse',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: Consumer<AuthProvider>(
          builder: (context, auth, _) {
            return auth.isAuthenticated ? const MainScreen() : const LoginPage();
          },
        ),
      ),
    );
  }
}
