import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class TankLevelCard extends StatelessWidget {
  final double percentage;
  final int currentLiters;
  final int maxLiters;

  const TankLevelCard({
    super.key,
    required this.percentage,
    required this.currentLiters,
    required this.maxLiters,
  });

  String get _status {
    if (percentage >= 60) return 'Optimal';
    if (percentage >= 30) return 'Moderate';
    return 'Low';
  }

  Color get _statusColor {
    if (percentage >= 60) return AppColors.secondary;
    if (percentage >= 30) return AppColors.tertiary;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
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
            left: BorderSide(color: AppColors.secondary, width: 4),
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CURRENT STORAGE',
                      style: textTheme.labelMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: textTheme.displayLarge?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$currentLiters / $maxLiters Liters',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _status,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Tank Visualizer with centered icon
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    // Base layer - lighter
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeInOut,
                        height: 160 * (percentage / 100),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    // Wave layer - animated
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(seconds: 4),
                        curve: Curves.easeInOut,
                        builder: (context, value, child) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 1000),
                            curve: Curves.easeInOut,
                            height: (160 * (percentage / 100)) - (5 * value),
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          );
                        },
                        onEnd: () {
                          // Loop would require state management
                        },
                      ),
                    ),
                  ],
                ),
              ),
              // Centered icon + label
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.propane_tank,
                    color: AppColors.primary,
                    size: 36,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'RESERVOIR A',
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}
