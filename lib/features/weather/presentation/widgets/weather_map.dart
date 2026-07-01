import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class WeatherMap extends StatelessWidget {
  const WeatherMap({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: 192,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: const Border(
          left: BorderSide(
            color: AppColors.primary,
            width: 4,
          ),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Image.network(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAN-9alfatgHqSe0yG7iX4WYQa1e1NPL7jfrKS6JbvTBUpgfu1SFiHDUskLNJm72MsNhMQQ64i6hPyBiVa8Mx4x_a8yPYs80por6EZSMKVqrxer85E8VEi36WrQ52B8nkKQubQcjLjNiNO16zSMzyKPTQw6uJWVTJSTZ6B9rBojOuAi30jJZb6bYVDUct9zNPkGxALo2SPInJ4-_OwAEl7U9Dm3_Xy2TQFwkzQmRozsTcQNc3X_yrLRTswx8s7ryANJtuf59EZX5oM',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.6),
                ],
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Localisation actuelle',
                  style: textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Zone Agricole Sud-Est',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
