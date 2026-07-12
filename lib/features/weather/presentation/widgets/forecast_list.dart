import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../weather/data/providers/weather_provider.dart';

class ForecastList extends StatelessWidget {
  /// Number of days to show. Defaults to 3 to match the design; pass 7 for full week.
  final int daysToShow;

  const ForecastList({super.key, this.daysToShow = 3});

  String _dayLabel(DateTime date) {
    final now = DateTime.now();
    final diff = date.difference(DateTime(now.year, now.month, now.day)).inDays;
    if (diff == 0) return "Aujourd'hui";
    if (diff == 1) return 'Demain';
    const days = [
      'Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi', 'Dimanche'
    ];
    return days[date.weekday - 1];
  }

  Color _iconColor(int code) {
    if (code == 0) return AppColors.tertiary;          // sunny → amber
    if (code <= 3) return AppColors.primary;           // cloudy → green
    if (code >= 95) return AppColors.secondary;        // storm
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final weatherProvider = Provider.of<WeatherProvider>(context);

    if (weatherProvider.isLoading) {
      return const SizedBox(
        height: 160,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    // Fallback forecast data matching the design
    final List<_FallbackDay> fallback = [
      _FallbackDay('Demain',   Icons.wb_cloudy,   AppColors.tertiary,  '36°', '22°'),
      _FallbackDay('Mercredi', Icons.cloud,        AppColors.primary,   '31°', '20°'),
      _FallbackDay('Jeudi',    Icons.thunderstorm, AppColors.secondary, '28°', '19°'),
    ];

    final daily = weatherProvider.forecast?.daily ?? [];
    final bool useLive = daily.isNotEmpty;
    final int count =
        useLive ? daily.length.clamp(0, daysToShow) : fallback.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Prévisions sur 3 jours',
          style: textTheme.labelLarge?.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.outlineVariant.withValues(alpha: 0.2),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: List.generate(count, (i) {
              final bool isLast = i == count - 1;

              if (useLive) {
                final day = daily[i];
                return _ForecastRow(
                  icon: day.icon,
                  iconColor: _iconColor(day.weatherCode),
                  label: _dayLabel(day.date),
                  high: '${day.maxTemp.toStringAsFixed(0)}°',
                  low: '${day.minTemp.toStringAsFixed(0)}°',
                  isLast: isLast,
                );
              } else {
                final d = fallback[i];
                return _ForecastRow(
                  icon: d.icon,
                  iconColor: d.color,
                  label: d.label,
                  high: d.high,
                  low: d.low,
                  isLast: isLast,
                );
              }
            }),
          ),
        ),
      ],
    );
  }
}

class _FallbackDay {
  final String label;
  final IconData icon;
  final Color color;
  final String high;
  final String low;
  const _FallbackDay(this.label, this.icon, this.color, this.high, this.low);
}

class _ForecastRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String high;
  final String low;
  final bool isLast;

  const _ForecastRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.high,
    required this.low,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: AppColors.surfaceContainerHigh,
                ),
              ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Icon + Day label
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.onSurface,
              ),
            ),
          ),
          // High / Low temps
          Text(
            high,
            style: textTheme.labelLarge?.copyWith(
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(width: 20),
          Text(
            low,
            style: textTheme.labelLarge?.copyWith(
              color: AppColors.outline,
            ),
          ),
        ],
      ),
    );
  }
}
