import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

class ZoneReportList extends StatelessWidget {
  const ZoneReportList({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'Rapport de Zone',
            style: textTheme.labelLarge?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.stackSm),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              _ZoneListItem(
                color: AppColors.secondary,
                name: 'Zone A - Maïs',
              ),
              Divider(
                color: AppColors.outlineVariant,
                height: 1,
                thickness: 1,
              ),
              _ZoneListItem(
                color: AppColors.tertiary,
                name: 'Zone B - Blé',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ZoneListItem extends StatelessWidget {
  final Color color;
  final String name;

  const _ZoneListItem({required this.color, required this.name});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      color: AppColors.surfaceContainerLowest,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: textTheme.bodyMedium,
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: AppColors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
