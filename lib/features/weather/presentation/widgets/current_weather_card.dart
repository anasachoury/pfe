import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../weather/data/providers/weather_provider.dart';
import '../../../weather/data/models/weather_model.dart';

class CurrentWeatherCard extends StatelessWidget {
  const CurrentWeatherCard({super.key});

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.forecast?.current;

    if (weatherProvider.isLoading && weather == null) {
      return Container(
        height: 220,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (weatherProvider.errorMessage != null && weather == null) {
      return Container(
        height: 120,
        decoration: BoxDecoration(
          color: AppColors.errorContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.cloud_off, color: AppColors.error),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Unable to load weather data.',
                style: textTheme.bodyMedium
                    ?.copyWith(color: AppColors.onErrorContainer),
              ),
            ),
          ],
        ),
      );
    }

    final temp = weather != null
        ? '${weather.temperature.toStringAsFixed(0)}°C'
        : '34°C';
    final description = weather?.description ?? 'Ensoleillé';
    final iconData =
        weather != null ? Weather.getIcon(weather.weatherCode) : Icons.light_mode;
    final updatedAt =
        weather != null ? _formatTime(DateTime.now()) : '14:30';

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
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
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            iconData,
            color: AppColors.tertiary,
            size: 80,
            fill: 1.0,
          ),
          const SizedBox(height: 8),
          Text(
            temp,
            style: textTheme.displayLarge?.copyWith(
              fontSize: 48,
              height: 1,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: textTheme.displaySmall?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'DERNIÈRE MISE À JOUR: $updatedAt'.toUpperCase(),
            style: textTheme.labelMedium?.copyWith(
              color: AppColors.outline,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
