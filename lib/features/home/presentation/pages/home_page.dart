import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/fade_in_widget.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/health_status_card.dart';
import '../widgets/soil_moisture_card.dart';
import '../widgets/small_stat_card.dart';
import '../widgets/alert_banner.dart';
import '../widgets/zone_report_list.dart';
import '../../data/providers/home_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    final reading = homeProvider.latestReading;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const HomeAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 96),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.stackMd),
            const FadeInWidget(
              delay: Duration(milliseconds: 100),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.marginMain),
                child: HealthStatusCard(),
              ),
            ),
            const SizedBox(height: AppSpacing.stackLg),
            FadeInWidget(
              delay: const Duration(milliseconds: 200),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMain),
                child: Column(
                  children: [
                    const SoilMoistureCard(),
                    const SizedBox(height: AppSpacing.stackMd),
                    Row(
                      children: [
                        Expanded(
                          child: SmallStatCard(
                            icon: Icons.thermostat,
                            label: 'Temp. Air',
                            value: '${reading?.environment.temperature.toStringAsFixed(1) ?? '31.2'}°C',
                            borderColor: AppColors.tertiary,
                            iconColor: AppColors.tertiary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.stackMd),
                        Expanded(
                          child: SmallStatCard(
                            icon: Icons.water_drop,
                            label: 'Réservoir',
                            value: '${reading?.water.tankLevel ?? '49.9'}%',
                            borderColor: AppColors.primary,
                            iconColor: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.stackLg),
            const FadeInWidget(
              delay: Duration(milliseconds: 300),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.marginMain),
                child: AlertBanner(),
              ),
            ),
            const SizedBox(height: AppSpacing.stackLg),
            const FadeInWidget(
              delay: Duration(milliseconds: 400),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.marginMain),
                child: ZoneReportList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
