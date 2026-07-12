import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../home/presentation/widgets/home_app_bar.dart';
import '../../data/providers/weather_provider.dart';
import '../widgets/agronomic_warning_banner.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/weather_detail_chips.dart';
import '../widgets/forecast_list.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.forecast?.current;

    // Only show heatwave warning when temperature is genuinely high
    final bool showAgronomicWarning =
        weather == null || weather.temperature >= 33.0;

    return Scaffold(
      backgroundColor: AppColors.surfaceContainerLow,
      appBar: const HomeAppBar(),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => weatherProvider.fetchWeather(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(
            top: AppSpacing.stackLg,
            bottom: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Agronomic Alert (conditional) ─────────────────────
              if (showAgronomicWarning) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.marginMain),
                  child: const AgronomicWarningBanner(),
                ),
                const SizedBox(height: AppSpacing.stackLg),
              ],

              // ── Current Weather Hero ──────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.marginMain),
                child: const CurrentWeatherCard(),
              ),

              const SizedBox(height: AppSpacing.stackLg),

              // ── Detail Chips (horizontal scroll) ──────────────────
              Padding(
                padding:
                    const EdgeInsets.only(left: AppSpacing.marginMain),
                child: const WeatherDetailChips(),
              ),

              const SizedBox(height: AppSpacing.stackLg),

              // ── 3-Day Forecast ────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.marginMain),
                child: const ForecastList(daysToShow: 3),
              ),

              const SizedBox(height: AppSpacing.stackSm),
            ],
          ),
        ),
      ),
    );
  }
}
