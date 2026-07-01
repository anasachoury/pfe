import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../weather/data/providers/weather_provider.dart';
import '../../../weather/data/models/weather_model.dart';

class CurrentWeatherCard extends StatefulWidget {
  const CurrentWeatherCard({super.key});

  @override
  State<CurrentWeatherCard> createState() => _CurrentWeatherCardState();
}

class _CurrentWeatherCardState extends State<CurrentWeatherCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
    _rotationAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.forecast?.current;

    if (weatherProvider.isLoading) {
      return const SizedBox(
        height: 300,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (weatherProvider.errorMessage != null) {
      return SizedBox(
        height: 300,
        child: Center(child: Text(weatherProvider.errorMessage!)),
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        gradient: const LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(AppSpacing.stackLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RotationTransition(
            turns: _rotationAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Icon(
                weather != null ? Weather.getIcon(weather.weatherCode) : Icons.light_mode,
                color: Colors.white,
                size: 80,
                fill: 1,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            weather != null ? '${weather.temperature.toStringAsFixed(0)}°C' : '31°C',
            style: textTheme.displayLarge?.copyWith(
              fontSize: 64,
              height: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            weather?.description ?? 'Ensoleillé',
            style: textTheme.displaySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: _WeatherStatItem(
                  icon: Icons.water_drop,
                  value: weather != null ? '${weather.relativeHumidity}%' : '49%',
                  label: 'Humidité',
                  delay: Duration.zero,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _WeatherStatItem(
                  icon: Icons.air,
                  value: weather != null ? '${weather.windSpeed.toStringAsFixed(1)} km/h' : '12 km/h',
                  label: 'Vent',
                  delay: const Duration(milliseconds: 300),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _WeatherStatItem(
                  icon: Icons.compress,
                  value: weather != null ? '${weather.pressure} hPa' : '1014 hPa',
                  label: 'Pression',
                  delay: const Duration(milliseconds: 600),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeatherStatItem extends StatefulWidget {
  final IconData icon;
  final String value;
  final String label;
  final Duration delay;

  const _WeatherStatItem({
    required this.icon,
    required this.value,
    required this.label,
    this.delay = Duration.zero,
  });

  @override
  State<_WeatherStatItem> createState() => _WeatherStatItemState();
}

class _WeatherStatItemState extends State<_WeatherStatItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _bounceAnimation = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    Future.delayed(widget.delay, () {
      if (mounted) {
        _controller.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withValues(alpha: 0.1),
      ),
      padding: const EdgeInsets.all(AppSpacing.stackMd),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: Listenable.merge([_scaleAnimation, _bounceAnimation]),
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _bounceAnimation.value),
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: child,
                ),
              );
            },
            child: Icon(
              widget.icon,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.value,
            style: textTheme.labelMedium?.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            widget.label.toUpperCase(),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
