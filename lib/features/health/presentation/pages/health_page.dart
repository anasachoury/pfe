import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../features/home/presentation/widgets/home_app_bar.dart';
import '../../../../features/home/presentation/widgets/feedback_strip.dart';
import '../../../../features/home/data/providers/home_provider.dart';
import '../widgets/health_score_gauge.dart';
import '../widgets/metric_card.dart';

class HealthPage extends StatelessWidget {
  const HealthPage({super.key});

  /// Derive a 0–100 health score from sensor values.
  int _computeHealthScore({
    required int chlorophyll,
    required double canopyTemp,
    required int leafWetness,
  }) {
    int score = 100;

    // Chlorophyll: healthy ≥ 40
    if (chlorophyll < 25) {
      score -= 30;
    } else if (chlorophyll < 35) {
      score -= 20;
    } else if (chlorophyll < 40) {
      score -= 10;
    }

    // Canopy temp: healthy < 32°C
    if (canopyTemp >= 38) {
      score -= 25;
    } else if (canopyTemp >= 35) {
      score -= 15;
    } else if (canopyTemp >= 32) {
      score -= 8;
    }

    // Leaf wetness: healthy 20–80
    if (leafWetness < 10) {
      score -= 8;
    } else if (leafWetness > 90) {
      score -= 5;
    }

    return score.clamp(0, 100);
  }

  String _healthLabel(int score) {
    if (score >= 75) return 'Healthy';
    if (score >= 50) return 'Moderate';
    return 'At Risk';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final homeProvider = Provider.of<HomeProvider>(context);
    final reading = homeProvider.latestReading;

    // ── Live data with design-defaults ──────────────────────────────────────
    final int chlorophyll = reading?.plant.chlorophyllIndex ?? 34;
    final double canopyTemp = reading?.plant.canopyTemperature ?? 31.2;
    final int plantHeight = reading?.plant.height ?? 184;
    final int leafWetness = reading?.plant.leafWetness ?? 45;

    final int score = _computeHealthScore(
      chlorophyll: chlorophyll,
      canopyTemp: canopyTemp,
      leafWetness: leafWetness,
    );

    // Warning if any metric is outside healthy range
    final bool chlorophyllWarning = chlorophyll < 40;
    final bool tempElevated = canopyTemp >= 32;
    final bool hasWarning = chlorophyllWarning || tempElevated;

    String? warningMessage;
    if (chlorophyllWarning && tempElevated) {
      warningMessage =
          'Chlorophyll declining & heat stress detected. Immediate action needed.';
    } else if (chlorophyllWarning) {
      warningMessage =
          'Chlorophyll index declining. Possible nutrient deficiency.';
    } else if (tempElevated) {
      warningMessage = 'Canopy temperature elevated. Possible heat stress.';
    }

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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Warning bar ───────────────────────────────────────
                    if (hasWarning && warningMessage != null) ...[
                      FeedbackStrip(
                        message: warningMessage,
                        icon: Icons.warning,
                        backgroundColor:
                            AppColors.tertiaryContainer.withValues(alpha: 0.25),
                        textColor: AppColors.tertiary,
                      ),
                      const SizedBox(height: AppSpacing.stackMd),
                    ],

                    // ── Health Score Card ─────────────────────────────────
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(
                                color: AppColors.secondary, width: 4),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 24),
                        child: Column(
                          children: [
                            Text(
                              'HEALTH SCORE',
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.onSurfaceVariant,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 20),
                            HealthScoreGauge(
                              score: score,
                              label: _healthLabel(score),
                              subtitle:
                                  'Your crop is performing 12% above regional average.',
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Metrics header ────────────────────────────────────
                    Text(
                      'Plant Metrics',
                      style: textTheme.displaySmall,
                    ),
                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Chlorophyll Index ─────────────────────────────────
                    MetricCard(
                      label: 'Chlorophyll Index',
                      value: chlorophyll.toStringAsFixed(1),
                      icon: Icons.eco,
                      badge: chlorophyll < 35
                          ? 'Warning'
                          : chlorophyll < 40
                              ? 'Low'
                              : 'Normal',
                      status: chlorophyll < 35
                          ? MetricStatus.warning
                          : chlorophyll < 40
                              ? MetricStatus.elevated
                              : MetricStatus.healthy,
                      sparklineData: [
                        (chlorophyll + 12).toDouble(),
                        (chlorophyll + 9).toDouble(),
                        (chlorophyll + 11).toDouble(),
                        (chlorophyll + 5).toDouble(),
                        (chlorophyll + 7).toDouble(),
                        (chlorophyll + 2).toDouble(),
                        chlorophyll.toDouble(),
                      ],
                      trend: '-4.2%',
                    ),

                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Plant Height ──────────────────────────────────────
                    MetricCard(
                      label: 'Plant Height',
                      value: '$plantHeight cm',
                      icon: Icons.straighten,
                      badge: '+2.3 cm/day',
                      status: MetricStatus.healthy,
                    ),

                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Canopy Temperature ────────────────────────────────
                    MetricCard(
                      label: 'Canopy Temp',
                      value: '${canopyTemp.toStringAsFixed(1)}°C',
                      icon: Icons.thermostat,
                      badge: canopyTemp >= 35
                          ? 'Critical'
                          : canopyTemp >= 32
                              ? 'Elevated'
                              : 'Normal',
                      status: canopyTemp >= 35
                          ? MetricStatus.warning
                          : canopyTemp >= 32
                              ? MetricStatus.elevated
                              : MetricStatus.healthy,
                    ),

                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Leaf Wetness ──────────────────────────────────────
                    MetricCard(
                      label: 'Leaf Wetness',
                      value: '$leafWetness%',
                      icon: Icons.water_drop,
                      badge: leafWetness < 20 ? 'Low' : 'Good',
                      status: leafWetness < 20
                          ? MetricStatus.warning
                          : MetricStatus.healthy,
                    ),

                    const SizedBox(height: AppSpacing.stackMd),

                    // ── Field Camera Placeholder ──────────────────────────
                    Container(
                      height: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.primary.withValues(alpha: 0.12),
                            AppColors.secondary.withValues(alpha: 0.08),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.camera_alt_outlined,
                                color: AppColors.onSurfaceVariant, size: 32),
                            const SizedBox(height: 8),
                            Text(
                              'Field Camera Feed',
                              style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.stackSm),
                  ],
                ),
              ),
            ),
    );
  }
}
