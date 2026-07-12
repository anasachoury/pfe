import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class FeedbackStrip extends StatelessWidget {
  final String message;
  final IconData icon;
  final Color? backgroundColor;
  final Color? textColor;

  const FeedbackStrip({
    super.key,
    required this.message,
    this.icon = Icons.warning,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bgColor = backgroundColor ?? AppColors.tertiary.withValues(alpha: 0.15);
    final fgColor = textColor ?? AppColors.tertiary;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: fgColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: fgColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: fgColor,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
