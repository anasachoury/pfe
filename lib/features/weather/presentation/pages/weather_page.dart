import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../home/presentation/widgets/home_app_bar.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/forecast_list.dart';
import '../widgets/weather_map.dart';
import '../widgets/agronomic_warning_banner.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const HomeAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          top: AppSpacing.stackLg,
          bottom: 128,
          left: AppSpacing.marginMain,
          right: AppSpacing.marginMain,
        ),
        child: Column(
          children: [
            const CurrentWeatherCard(),
            const SizedBox(height: AppSpacing.stackLg),
            const ForecastList(),
            const SizedBox(height: AppSpacing.stackLg),
            const WeatherMap(),
            const SizedBox(height: AppSpacing.stackLg),
            const AgronomicWarningBanner(),
          ],
        ),
      ),
    );
  }
}
