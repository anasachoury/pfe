import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../weather/data/providers/weather_provider.dart';

class WeatherDetailChips extends StatelessWidget {
  const WeatherDetailChips({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.forecast?.current;

    final humidity =
        weather != null ? '${weather.relativeHumidity}%' : '42%';
    final wind = weather != null
        ? '${weather.windSpeed.toStringAsFixed(0)} km/h'
        : '12 km/h';
    final pressure =
        weather != null ? '${weather.pressure} hPa' : '1014 hPa';

    return SizedBox(
      height: 110,
      child: ListView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        children: [
          _DetailChip(
            icon: Icons.water_drop,
            label: 'Humidité',
            value: humidity,
          ),
          const SizedBox(width: 12),
          _DetailChip(
            icon: Icons.air,
            label: 'Vent',
            value: wind,
          ),
          const SizedBox(width: 12),
          _DetailChip(
            icon: Icons.compress,
            label: 'Pression',
            value: pressure,
          ),
          const SizedBox(width: 20), // padding at end
        ],
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 140,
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
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 2),
          const Spacer(),
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: textTheme.displaySmall?.copyWith(
              color: AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
