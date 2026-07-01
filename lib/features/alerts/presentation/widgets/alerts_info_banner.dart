import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class AlertsInfoBanner extends StatelessWidget {
  const AlertsInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info,
            color: AppColors.onSecondaryContainer,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Les protocoles d\'irrigation ont été suspendus automatiquement pour la Zone B jusqu\'à l\'acquittement.',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.onSecondaryContainer,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
