import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/alerts/presentation/pages/alerts_page.dart';
import '../../features/weather/presentation/pages/weather_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/home/presentation/widgets/home_bottom_nav.dart';
import '../../features/home/data/providers/home_provider.dart';
import '../../features/weather/data/providers/weather_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    AlertsPage(),
    WeatherPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final homeProvider = Provider.of<HomeProvider>(context, listen: false);
      homeProvider.fetchLatestSensorData();
      final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);
      weatherProvider.fetchWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: HomeBottomNav(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
