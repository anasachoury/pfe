import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class StatGridCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? unit;
  final bool hasWarning;
  final IconData? warningIcon;
  final Color? borderColor;
  final Color? iconColor;
  final bool filledIcon;

  const StatGridCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.unit,
    this.hasWarning = false,
    this.warningIcon,
    this.borderColor,
    this.iconColor,
    this.filledIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final effectiveBorderColor = borderColor ?? 
        (hasWarning ? AppColors.tertiaryContainer : AppColors.secondary);
    final effectiveIconColor = iconColor ?? effectiveBorderColor;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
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
            left: BorderSide(color: effectiveBorderColor, width: 4),
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Icon and label
            Row(
              children: [
                Icon(
                  icon,
                  color: effectiveIconColor,
                  size: 24,
                  fill: filledIcon ? 1.0 : 0.0,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Value
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    value,
                    style: textTheme.displaySmall?.copyWith(
                      color: hasWarning 
                          ? AppColors.tertiaryContainer
                          : AppColors.onSurface,
                      height: 1,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (unit != null) ...[
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 1),
                    child: Text(
                      unit!,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
                if (hasWarning && warningIcon != null) ...[
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 1),
                    child: Icon(
                      warningIcon,
                      color: AppColors.error,
                      size: 14,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
