import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_scale_tap.dart';

class QuickActionsGrid extends StatelessWidget {
  final Function(String)? onActionTap;

  const QuickActionsGrid({super.key, this.onActionTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final actions = [
      {
        'icon': Icons.analytics,
        'label': 'Statistiques',
        'color': AppColors.secondaryContainer,
        'textColor': AppColors.onSecondaryContainer,
      },
      {
        'icon': Icons.edit_note,
        'label': 'Profil',
        'color': AppColors.surfaceContainerLow,
        'textColor': AppColors.primary,
      },
      {
        'icon': Icons.share,
        'label': 'Partager',
        'color': AppColors.surfaceContainerLow,
        'textColor': AppColors.onSurface,
      },
      {
        'icon': Icons.help_outline,
        'label': 'Aide',
        'color': AppColors.surfaceContainerLow,
        'textColor': AppColors.onSurface,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return AnimatedScaleTap(
          onTap: () {
            if (onActionTap != null) {
              onActionTap!(action['label'] as String);
            }
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: action['color'] as Color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  action['icon'] as IconData,
                  color: action['textColor'] as Color,
                  size: 28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                action['label'] as String,
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}
