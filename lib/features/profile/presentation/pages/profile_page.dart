import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/fade_in_widget.dart';
import '../../../../features/home/presentation/widgets/home_app_bar.dart';
import '../widgets/user_profile_card.dart';
import '../widgets/quick_actions_grid.dart';
import '../widgets/settings_tile.dart';
import '../widgets/settings_switch_tile.dart';
import '../../../auth/data/providers/auth_provider.dart';
import '../../../auth/data/models/user_model.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;
  String _selectedLanguage = 'Français';
  String _selectedTheme = 'Clair';

  final List<String> _languages = ['Français', 'English', 'Español'];
  final List<String> _themes = ['Clair', 'Sombre', 'Système'];

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choisir la langue'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: _languages
              .map((lang) => RadioListTile<String>(
                    title: Text(lang),
                    value: lang,
                    groupValue: _selectedLanguage,
                    onChanged: (value) {
                      setState(() {
                        _selectedLanguage = value!;
                      });
                      Navigator.pop(context);
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choisir le thème'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: _themes
              .map((theme) => RadioListTile<String>(
                    title: Text(theme),
                    value: theme,
                    groupValue: _selectedTheme,
                    onChanged: (value) {
                      setState(() {
                        _selectedTheme = value!;
                      });
                      Navigator.pop(context);
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final authProvider = Provider.of<AuthProvider>(context);
    final User? user = authProvider.user;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: const HomeAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          top: AppSpacing.stackLg,
          bottom: 128,
          left: AppSpacing.marginMain,
          right: AppSpacing.marginMain,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const FadeInWidget(
              delay: Duration(milliseconds: 100),
              child: UserProfileCard(),
            ),
            const SizedBox(height: AppSpacing.stackLg),
            FadeInWidget(
              delay: const Duration(milliseconds: 200),
              child: QuickActionsGrid(
                onActionTap: (label) {
                  _showSnackbar('Action: $label');
                },
              ),
            ),
            const SizedBox(height: AppSpacing.stackLg),

            // Settings Section
            FadeInWidget(
              delay: const Duration(milliseconds: 300),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Paramètres',
                    style: textTheme.headlineSmall?.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.stackMd),
                  Container(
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
                    child: Column(
                      children: [
                        SettingsSwitchTile(
                          icon: Icons.notifications_active,
                          title: 'Notifications',
                          subtitle: 'Recevoir des alertes',
                          value: _notificationsEnabled,
                          onChanged: (value) {
                            setState(() {
                              _notificationsEnabled = value;
                            });
                            _showSnackbar(
                                'Notifications ${value ? 'activées' : 'désactivées'}');
                          },
                        ),
                        const Divider(
                            height: 1, color: AppColors.surfaceContainerHigh),
                        SettingsSwitchTile(
                          icon: Icons.location_on,
                          title: 'Localisation',
                          subtitle: 'GPS activé',
                          value: _locationEnabled,
                          onChanged: (value) {
                            setState(() {
                              _locationEnabled = value;
                            });
                            _showSnackbar(
                                'Localisation ${value ? 'activée' : 'désactivée'}');
                          },
                        ),
                        const Divider(
                            height: 1, color: AppColors.surfaceContainerHigh),
                        SettingsTile(
                          icon: Icons.language,
                          title: 'Langue',
                          subtitle: _selectedLanguage,
                          trailing: Icon(
                            Icons.chevron_right,
                            color: AppColors.onSurfaceVariant,
                          ),
                          onTap: _showLanguageDialog,
                        ),
                        const Divider(
                            height: 1, color: AppColors.surfaceContainerHigh),
                        SettingsTile(
                          icon: Icons.palette,
                          title: 'Thème',
                          subtitle: _selectedTheme,
                          trailing: Icon(
                            Icons.chevron_right,
                            color: AppColors.onSurfaceVariant,
                          ),
                          onTap: _showThemeDialog,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.stackLg),

            // About Section
            FadeInWidget(
              delay: const Duration(milliseconds: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'À propos',
                    style: textTheme.headlineSmall?.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.stackMd),
                  Container(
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
                    child: Column(
                      children: [
                        SettingsTile(
                          icon: Icons.info_outline,
                          title: 'À propos d\'AgriPulse',
                          trailing: Icon(
                            Icons.chevron_right,
                            color: AppColors.onSurfaceVariant,
                          ),
                          onTap: () => _showSnackbar('À propos d\'AgriPulse'),
                        ),
                        const Divider(
                            height: 1, color: AppColors.surfaceContainerHigh),
                        SettingsTile(
                          icon: Icons.description,
                          title: 'Conditions d\'utilisation',
                          trailing: Icon(
                            Icons.chevron_right,
                            color: AppColors.onSurfaceVariant,
                          ),
                          onTap: () =>
                              _showSnackbar('Conditions d\'utilisation'),
                        ),
                        const Divider(
                            height: 1, color: AppColors.surfaceContainerHigh),
                        SettingsTile(
                          icon: Icons.privacy_tip_outlined,
                          title: 'Politique de confidentialité',
                          trailing: Icon(
                            Icons.chevron_right,
                            color: AppColors.onSurfaceVariant,
                          ),
                          onTap: () =>
                              _showSnackbar('Politique de confidentialité'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.stackLg),

            // Logout Button
            FadeInWidget(
              delay: const Duration(milliseconds: 500),
              child: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Se déconnecter'),
                      content:
                          const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Annuler'),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            Navigator.pop(context);
                            await authProvider.logout();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.errorContainer,
                            foregroundColor: AppColors.onErrorContainer,
                          ),
                          child: const Text('Se déconnecter'),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.errorContainer,
                  foregroundColor: AppColors.onErrorContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  minimumSize: const Size(double.infinity, 56),
                ),
                icon: const Icon(Icons.logout),
                label: const Text('Se déconnecter'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
