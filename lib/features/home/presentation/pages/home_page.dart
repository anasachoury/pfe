import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/animated_scale_tap.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/feedback_strip.dart';
import '../widgets/tank_level_card.dart';
import '../widgets/stat_grid_card.dart';
import '../widgets/trend_chart_card.dart';
import '../widgets/field_condition_card.dart';
import '../../data/providers/home_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    final reading = homeProvider.latestReading;

    final double tankLevel = reading?.water.tankLevel.toDouble() ?? 49.9;
    final int currentLiters = ((tankLevel / 100) * 5000).round();
    final double flowRate = reading?.water.flowRate ?? 4.32;
    final double waterPh = reading?.water.pH ?? 7.71;
    final int tds = reading?.water.tds ?? 248;
    final bool tankLow = homeProvider.tankLow;
    final bool phWarning = homeProvider.phWarning;

    String? feedbackMessage;
    if (tankLow && phWarning) {
      feedbackMessage = 'Tank level low & pH out of range. Check your system.';
    } else if (tankLow) {
      feedbackMessage = 'Tank level dropping. Estimated empty in 18 hours.';
    } else if (phWarning) {
      feedbackMessage = 'Water pH out of optimal range (6.5–7.5). Review now.';
    }

    final weeklyData = _buildWeeklyData(
      homeProvider.historicalReadings,
      reading?.water.tankLevel,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const HomeAppBar(),
      body: homeProvider.isLoading && reading == null
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => homeProvider.fetchAll(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(
                  bottom: 24,
                  left: AppSpacing.marginMain,
                  right: AppSpacing.marginMain,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Feedback Strip ────────────────────────────────────────
                    if (feedbackMessage != null) ...[
                      FeedbackStrip(
                        message: feedbackMessage,
                        icon: Icons.warning,
                        backgroundColor: AppColors.tertiaryContainer,
                        textColor: AppColors.onTertiaryContainer,
                      ),
                      const SizedBox(height: AppSpacing.stackLg),
                    ],

                    // ── Tank Level Card ───────────────────────────────────────
                    AnimatedScaleTap(
                      child: TankLevelCard(
                        percentage: tankLevel,
                        currentLiters: currentLiters,
                        maxLiters: 5000,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.stackLg),

                    // ── Stats Grid 2×2 ────────────────────────────────────────
                    GridView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.2,
                      ),
                      children: [
                        // Flow Rate
                        StatGridCard(
                          icon: Icons.waves,
                          label: 'Flow Rate',
                          value: flowRate.toStringAsFixed(2),
                          unit: 'L/m',
                          borderColor: AppColors.secondary,
                          iconColor: AppColors.secondary,
                        ),
                        // Water pH (Warning)
                        StatGridCard(
                          icon: Icons.science,
                          label: 'Water pH',
                          value: waterPh.toStringAsFixed(2),
                          hasWarning: phWarning,
                          warningIcon: waterPh > 7.5
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                          borderColor: AppColors.tertiaryContainer,
                          iconColor: AppColors.tertiaryContainer,
                          filledIcon: true,
                        ),
                        // TDS
                        StatGridCard(
                          icon: Icons.opacity,
                          label: 'TDS',
                          value: tds.toString(),
                          unit: 'ppm',
                          borderColor: AppColors.secondary,
                          iconColor: AppColors.secondary,
                        ),
                        // Irrigation
                        StatGridCard(
                          icon: Icons.grain,
                          label: 'Irrigation',
                          value: 'Standby',
                          borderColor: AppColors.outline,
                          iconColor: AppColors.outline,
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.stackLg),

                    // ── 7-Day Trend Chart ─────────────────────────────────────
                    TrendChartCard(weeklyData: weeklyData),

                    const SizedBox(height: AppSpacing.stackLg),

                    // ── Field Conditions ──────────────────────────────────────
                    Container(
                      constraints: const BoxConstraints(minHeight: 64),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.surfaceContainer,
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Circular icon container
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.secondaryContainer,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.location_on,
                              color: AppColors.secondary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Text
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'North Orchard Valve',
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Active • Zone 4',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          // Chevron
                          Icon(
                            Icons.chevron_right,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.stackSm),
                  ],
                ),
              ),
            ),
    );
  }

  List<double> _buildWeeklyData(
    List<dynamic>? history,
    int? currentTankLevel,
  ) {
    if (history != null && history.length >= 7) {
      return history
          .take(7)
          .toList()
          .reversed
          .map((r) => (r.water.tankLevel as int).toDouble())
          .toList();
    }
    final current = (currentTankLevel ?? 50).toDouble();
    return [
      current + 15,
      current + 8,
      current + 22,
      current + 5,
      current + 18,
      current + 10,
      current,
    ];
  }
}
