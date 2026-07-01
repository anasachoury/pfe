import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

class AgronomicWarningBanner extends StatelessWidget {
  const AgronomicWarningBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.tertiaryFixed,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.onTertiaryContainer,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppSpacing.stackMd),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.onTertiaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.warning,
              color: AppColors.tertiaryFixed,
              fill: 1,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Alerte Agronomique',
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.onTertiaryFixed,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Attention : Risque de canicule demain - Augmentez l\'irrigation.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onTertiaryFixedVariant,
                    height: 1.2,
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
