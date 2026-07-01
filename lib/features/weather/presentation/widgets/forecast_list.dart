import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../weather/data/providers/weather_provider.dart';
import '../../../weather/data/models/weather_model.dart';

class ForecastList extends StatelessWidget {
  const ForecastList({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final daily = weatherProvider.forecast?.daily ?? [];

    if (weatherProvider.isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (weatherProvider.errorMessage != null) {
      return SizedBox(
        height: 200,
        child: Center(child: Text(weatherProvider.errorMessage!)),
      );
    }

    // Helper function to get French day name
    String getDayName(DateTime date) {
      final now = DateTime.now();
      final difference = date.difference(now).inDays;
      if (difference == 0) return "Aujourd'hui";
      if (difference == 1) return "Demain";

      const days = ["Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi", "Dimanche"];
      return days[date.weekday - 1];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Prévisions sur 7 jours',
          style: textTheme.displaySmall,
        ),
        const SizedBox(height: 8),
        Container(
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
            border: const Border(
              left: BorderSide(
                color: AppColors.secondary,
                width: 4,
              ),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: daily.asMap().entries.map((entry) {
              final index = entry.key;
              final day = entry.value;
              return _ForecastItem(
                day: getDayName(day.date),
                icon: day.icon,
                iconColor: AppColors.primary,
                highTemp: '${day.maxTemp.toStringAsFixed(0)}°',
                lowTemp: '${day.minTemp.toStringAsFixed(0)}°',
                isFirst: index == 0,
                isLast: index == daily.length - 1,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _ForecastItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final Color iconColor;
  final String highTemp;
  final String lowTemp;
  final bool isFirst;
  final bool isLast;

  const _ForecastItem({
    required this.day,
    required this.icon,
    required this.iconColor,
    required this.highTemp,
    required this.lowTemp,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          constraints: const BoxConstraints(minHeight: 64),
          decoration: BoxDecoration(
            border: isLast
                ? null
                : Border(
                    bottom: BorderSide(
                      color: AppColors.surfaceVariant,
                    ),
                  ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
                      child: Text(
                        day,
                        style: textTheme.labelLarge,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(
                      icon,
                      color: iconColor,
                      fill: 1,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Text(
                    highTemp,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    lowTemp,
                    style: textTheme.bodyLarge?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
