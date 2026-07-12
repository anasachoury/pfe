import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class TrendChartCard extends StatelessWidget {
  final List<double> weeklyData;

  const TrendChartCard({
    super.key,
    required this.weeklyData,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

    final maxValue = weeklyData.reduce((a, b) => a > b ? a : b);
    final normalizedData = weeklyData.map((v) => (v / maxValue) * 100).toList();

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
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '7-Day Trends',
                style: textTheme.displaySmall,
              ),
              Text(
                'Last update: 5m ago',
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Chart
          SizedBox(
            height: 128,
            child: Stack(
              children: [
                // Grid lines (3 lines)
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 1,
                      color: AppColors.onSurface.withValues(alpha: 0.1),
                    ),
                    Container(
                      height: 1,
                      color: AppColors.onSurface.withValues(alpha: 0.1),
                    ),
                    Container(
                      height: 1,
                      color: AppColors.onSurface.withValues(alpha: 0.1),
                    ),
                  ],
                ),
                // Bars
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (index) {
                    final height = normalizedData[index];
                    final isLast = index == 6;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 1),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300 + (index * 50)),
                          curve: Curves.easeOut,
                          height: (128 * height / 100),
                          decoration: BoxDecoration(
                            color: isLast
                                ? AppColors.secondary
                                : AppColors.secondaryContainer,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(2),
                            ),
                            boxShadow: isLast
                                ? [
                                    BoxShadow(
                                      color: AppColors.secondary
                                          .withValues(alpha: 0.2),
                                      blurRadius: 12,
                                      spreadRadius: 0,
                                    ),
                                  ]
                                : null,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Day labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days.map((day) {
              return Expanded(
                child: Text(
                  day,
                  textAlign: TextAlign.center,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
