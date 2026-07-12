import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../features/home/presentation/widgets/home_app_bar.dart';
import '../../../../features/home/data/providers/home_provider.dart';
import '../widgets/alert_card.dart';
import '../widgets/map_preview.dart';
import '../widgets/alerts_info_banner.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final homeProvider = Provider.of<HomeProvider>(context);
    final alerts = homeProvider.activeAlerts;
    final isLoading = homeProvider.isLoading && homeProvider.latestReading == null;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const HomeAppBar(),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => homeProvider.fetchAll(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 96),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.marginMain,
              vertical: AppSpacing.stackLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ────────────────────────────────────────────
                Text('Alertes Actives', style: textTheme.displayLarge),
                const SizedBox(height: 4),
                Text(
                  isLoading
                      ? 'Chargement des données...'
                      : alerts.isEmpty
                          ? 'Aucun incident actif. Tout est normal.'
                          : '${alerts.length} incident${alerts.length > 1 ? 's' : ''} '
                            'nécessite${alerts.length > 1 ? 'nt' : ''} votre attention.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: AppSpacing.stackLg),

                // ── Loading state ─────────────────────────────────────
                if (isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: CircularProgressIndicator(),
                    ),
                  )

                // ── All clear state ───────────────────────────────────
                else if (alerts.isEmpty) ...[
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle,
                            color: AppColors.secondary, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Tous les capteurs sont dans les plages optimales.',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]

                // ── Live alert cards ──────────────────────────────────
                else
                  ...alerts.map((alert) => Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.stackLg,
                        ),
                        child: AlertCard(
                          severity: alert.severity == AlertSeverity.critical
                              ? AlertCardSeverity.critical
                              : AlertCardSeverity.warning,
                          title: alert.title,
                          timeAgo: 'À l\'instant',
                          detailIcon: _iconFor(alert.icon),
                          detailText: alert.detailText,
                          detailValue: alert.detailValue,
                          detailUnit: alert.detailUnit,
                        ),
                      )),

                const SizedBox(height: AppSpacing.stackLg),
                const MapPreview(),
                const SizedBox(height: AppSpacing.stackLg),
                const AlertsInfoBanner(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _iconFor(SensorAlertIcon icon) {
    switch (icon) {
      case SensorAlertIcon.science:
        return Icons.science;
      case SensorAlertIcon.thermostat:
        return Icons.thermostat;
      case SensorAlertIcon.water:
        return Icons.water_drop;
      case SensorAlertIcon.eco:
        return Icons.eco;
    }
  }
}
