import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/providers.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/user_preferences.dart';
import '../../../shared/widgets/toggle_switch.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  void _showLanguageDialog() {
    final currentLocale = ref.read(localeProvider);
    final firestore = ref.read(firestoreServiceProvider);
    final storage = ref.read(secureStorageServiceProvider);
    final user = ref.read(authControllerProvider).valueOrNull;
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text(
          l10n.language,
          style: AppTypography.headlineSmall,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Text('🇬🇧', style: TextStyle(fontSize: 24)),
              title: const Text('English'),
              trailing: currentLocale.languageCode == 'en'
                  ? const Icon(Icons.check_circle, color: AppColors.primaryFixed)
                  : null,
              onTap: () {
                ref.read(localeProvider.notifier).state = const Locale('en');
                storage.write(SecureStorageService.selectedLocale, 'en');
                if (user != null) {
                  firestore.userDoc(user.id).update({'locale': 'en'});
                }
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: const Text('🇹🇷', style: TextStyle(fontSize: 24)),
              title: const Text('Türkçe'),
              trailing: currentLocale.languageCode == 'tr'
                  ? const Icon(Icons.check_circle, color: AppColors.primaryFixed)
                  : null,
              onTap: () {
                ref.read(localeProvider.notifier).state = const Locale('tr');
                storage.write(SecureStorageService.selectedLocale, 'tr');
                if (user != null) {
                  firestore.userDoc(user.id).update({'locale': 'tr'});
                }
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showUnitDialog() {
    final currentUnit = ref.read(settingsProvider).unitSystem;
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text(
          l10n.unitsMeasurements,
          style: AppTypography.headlineSmall,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.straighten, color: AppColors.primaryFixed),
              title: const Text('KG / CM'),
              subtitle: Text(l10n.metricSystem),
              trailing: currentUnit == UnitSystem.metric
                  ? const Icon(Icons.check_circle, color: AppColors.primaryFixed)
                  : null,
              onTap: () {
                ref.read(settingsProvider.notifier).setUnitSystem(UnitSystem.metric);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: const Icon(Icons.straighten, color: AppColors.primaryFixed),
              title: const Text('LBS / IN'),
              subtitle: Text(l10n.imperialSystem),
              trailing: currentUnit == UnitSystem.imperial
                  ? const Icon(Icons.check_circle, color: AppColors.primaryFixed)
                  : null,
              onTap: () {
                ref.read(settingsProvider.notifier).setUnitSystem(UnitSystem.imperial);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authControllerProvider).valueOrNull;
    final currentLocale = ref.watch(localeProvider);
    final prefs = ref.watch(settingsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurface),
            ),
            title: Text(
              l10n.settingsTitle,
              style: AppTypography.headlineSmall.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_outlined,
                    color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          SliverPadding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.sm),
                _buildAccountCard(l10n, user),
                const SizedBox(height: AppSpacing.md),
                _buildSection(
                  l10n.preferences,
                  [
                    _buildNavRow(
                      Icons.monitor_weight_outlined,
                      l10n.bodyMetrics,
                      onTap: () => context.push('/edit-biometrics'),
                    ),
                    _buildToggleRow(
                      Icons.dark_mode,
                      l10n.darkMode,
                      prefs.darkMode,
                      (v) => ref.read(settingsProvider.notifier).setDarkMode(v),
                    ),
                    _buildToggleRow(
                      Icons.notifications,
                      l10n.pushNotifications,
                      prefs.pushNotifications,
                      (v) => ref.read(settingsProvider.notifier).setPushNotifications(v),
                    ),
                    _buildNavRow(
                      Icons.language,
                      '${l10n.language} / Dil',
                      trailing: Text(
                        currentLocale.languageCode == 'tr' ? 'Türkçe' : 'English',
                        style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurface,
                          fontSize: 11,
                        ),
                      ),
                      onTap: _showLanguageDialog,
                    ),
                    _buildNavRow(
                      Icons.straighten,
                      l10n.unitsMeasurements,
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          prefs.unitSystem == UnitSystem.metric ? l10n.kgCm : 'LBS/IN',
                          style: AppTypography.labelBold.copyWith(
                            color: AppColors.onSurface,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      onTap: _showUnitDialog,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                _buildSection(
                  l10n.integrationsDevices,
                  [
                    _buildNavRow(
                      Icons.health_and_safety,
                      l10n.appleHealth,
                      trailing: Text(
                        l10n.connected,
                        style: AppTypography.labelBold.copyWith(
                          color: AppColors.primaryFixed,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    _buildNavRow(
                      Icons.fitness_center,
                      l10n.googleFit,
                      trailing: Text(
                        l10n.connected,
                        style: AppTypography.labelBold.copyWith(
                          color: AppColors.primaryFixed,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    _buildNavRow(
                      Icons.bluetooth_disabled,
                      l10n.heartRateMonitor,
                      trailing: Text(
                        l10n.disconnected,
                        style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurfaceVariant,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                _buildSection(
                  l10n.supportLegal,
                  [
                    _buildNavRow(
                      Icons.policy_outlined,
                      l10n.privacyPolicy,
                      onTap: () => context.push('/privacy-policy'),
                    ),
                    _buildNavRow(
                      Icons.help_outline,
                      l10n.helpSupport,
                      iconColor: AppColors.cyanAccent,
                      onTap: () => context.push('/help-support'),
                    ),
                    _buildNavRow(
                      Icons.info_outline,
                      l10n.aboutApp,
                      onTap: () => context.push('/about-app'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                _buildLogoutButton(l10n),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountCard(AppLocalizations l10n, dynamic user) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryFixed, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryFixed.withOpacity(0.2),
                  blurRadius: 10,
                ),
              ],
            ),
            child: ClipOval(
              child: Container(
                color: AppColors.surfaceContainerHigh,
                child: const Icon(Icons.person,
                    color: AppColors.onSurfaceVariant, size: 28),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.displayName ?? '',
                  style: AppTypography.headlineSmall,
                ),
                Text(
                  user?.email ?? '',
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cyanAccent),
            ),
            child: GestureDetector(
              onTap: () => context.push('/athlete-profile'),
              child: Text(
                l10n.editProfile,
                style: AppTypography.labelBold.copyWith(
                  color: AppColors.cyanAccent,
                  fontSize: 10,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            children: children.asMap().entries.map((entry) {
              final isLast = entry.key == children.length - 1;
              return Column(
                children: [
                  entry.value,
                  if (!isLast)
                    const Divider(
                      height: 1,
                      indent: 16,
                      endIndent: 16,
                      color: AppColors.surfaceContainerHighest,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleRow(
      IconData icon, String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.onSurfaceVariant, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.onSurface,
              ),
            ),
          ),
          ToggleSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _buildNavRow(IconData icon, String label,
      {Widget? trailing,
      Color? iconColor,
      VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? AppColors.onSurfaceVariant, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 8), trailing],
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right,
                color: AppColors.onSurfaceVariant, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(AppLocalizations l10n) {
    return GestureDetector(
      onTap: () async {
        await ref.read(authControllerProvider.notifier).signOut();
        if (mounted) context.go('/login');
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.error, width: 1),
        ),
        child: Center(
          child: Text(
            l10n.logout,
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.error,
              fontSize: 14,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }
}
