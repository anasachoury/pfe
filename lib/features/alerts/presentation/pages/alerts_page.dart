import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../features/home/presentation/widgets/home_app_bar.dart';
import '../widgets/alert_card.dart';
import '../widgets/map_preview.dart';
import '../widgets/alerts_info_banner.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const HomeAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 96),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.marginMain,
            vertical: AppSpacing.stackLg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alertes Actives',
                    style: textTheme.displayLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '2 incidents nécessitent votre attention immédiate.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.stackLg),
              const AlertCard(
                severity: AlertSeverity.critical,
                title: 'pH bas Zone B',
                timeAgo: 'Il y a 5 min',
                detailIcon: Icons.science,
                detailText: 'pH actuel',
                detailValue: '5.2',
                detailUnit: ' (Seuil: 6.0)',
              ),
              const SizedBox(height: AppSpacing.stackLg),
              const AlertCard(
                severity: AlertSeverity.warning,
                title: 'Température élevée',
                timeAgo: 'Il y a 22 min',
                detailIcon: Icons.thermostat,
                detailText: 'Température',
                detailValue: '34.5',
                detailUnit: '°C (Serre 04)',
              ),
              const SizedBox(height: AppSpacing.stackLg),
              const MapPreview(),
              const SizedBox(height: AppSpacing.stackLg),
              const AlertsInfoBanner(),
            ],
          ),
        ),
      ),
    );
  }
}
