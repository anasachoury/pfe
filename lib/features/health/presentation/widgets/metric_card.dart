import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'sparkline.dart';

enum MetricStatus { healthy, warning, elevated, normal }

class MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final String? badge;
  final MetricStatus status;
  final IconData icon;
  final List<double>? sparklineData;
  final String? trend; // e.g. "-4.2%" or "+2.3 cm/day"

  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.badge,
    this.status = MetricStatus.normal,
    this.sparklineData,
    this.trend,
  });

  Color get _accentColor {
    switch (status) {
      case MetricStatus.warning:
        return AppColors.error;
      case MetricStatus.elevated:
        return AppColors.tertiaryFixedDim;
      case MetricStatus.healthy:
      case MetricStatus.normal:
        return AppColors.secondary;
    }
  }

  Color get _badgeBg {
    switch (status) {
      case MetricStatus.warning:
        return AppColors.errorContainer;
      case MetricStatus.elevated:
        return AppColors.tertiaryFixed.withValues(alpha: 0.3);
      case MetricStatus.healthy:
      case MetricStatus.normal:
        return AppColors.secondaryContainer;
    }
  }

  Color get _badgeText {
    switch (status) {
      case MetricStatus.warning:
        return AppColors.error;
      case MetricStatus.elevated:
        return AppColors.tertiaryFixedDim;
      case MetricStatus.healthy:
      case MetricStatus.normal:
        return AppColors.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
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
            left: BorderSide(color: _accentColor, width: 4),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: label + value + badge
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      value,
                      style: textTheme.displaySmall?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    if (badge != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _badgeBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          badge!,
                          style: textTheme.labelMedium?.copyWith(
                            color: _badgeText,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          // Right: icon + sparkline + trend
          SizedBox(
            width: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: _accentColor, size: 16),
                ),
                if (sparklineData != null) ...[
                  const SizedBox(height: 1),
                  Sparkline(
                    data: sparklineData!,
                    color: _accentColor,
                    height: 24,
                  ),
                ],
                if (trend != null) ...[
                  Text(
                    trend!,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 9,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
