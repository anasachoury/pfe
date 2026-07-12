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
          color: AppColors.outlineVariant.withValues(alpha: 0.3),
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
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: AppColors.tertiaryFixedDim, width: 4),
          ),
        ),
        padding: const EdgeInsets.all(AppSpacing.stackMd),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.warning,
              color: AppColors.tertiaryContainer,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alerte Agronomique',
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.tertiaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Risque de canicule demain - Augmentez l'irrigation.",
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.onTertiaryFixedVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
