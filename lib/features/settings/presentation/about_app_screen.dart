import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';

class AboutAppScreen extends StatefulWidget {
  const AboutAppScreen({super.key});

  @override
  State<AboutAppScreen> createState() => _AboutAppScreenState();
}

class _AboutAppScreenState extends State<AboutAppScreen> {
  final _scrollController = ScrollController();

  List<Map<String, dynamic>> _getInfoItems(AppLocalizations l10n) => [
    {
      'icon': Icons.code,
      'color': AppColors.cyanAccent,
      'title': l10n.designedDevelopedBy,
      'subtitle': l10n.soloDeveloper,
      'action': 'github',
    },
    {
      'icon': Icons.history,
      'color': AppColors.primaryFixed,
      'title': l10n.releaseNotes,
      'subtitle': 'v1.0.0',
      'action': 'releases',
    },
    {
      'icon': Icons.description,
      'color': AppColors.onSurfaceVariant,
      'title': l10n.thirdPartyLicenses,
      'subtitle': l10n.openSourceDependencies,
      'action': 'licenses',
    },
    {
      'icon': Icons.gavel,
      'color': AppColors.onSurfaceVariant,
      'title': l10n.termsConditions,
      'subtitle': l10n.legalAgreements,
      'action': 'terms',
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurface),
          onPressed: () => context.pop(),
        ),
        title: Text(
          l10n.aboutApp,
          style: AppTypography.headlineSmall.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.xl),
                _buildHeroSection(),
                const SizedBox(height: AppSpacing.xl),
                _buildMissionCard(),
                const SizedBox(height: AppSpacing.xl),
                _buildInfoList(),
                const SizedBox(height: AppSpacing.xl),
                _buildSocialSection(),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: Text(
                    l10n.copyrightText,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.onSurfaceVariant.withOpacity(0.6),
                    ),
                  ),
                ),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surfaceContainerLow,
            border: Border.all(color: AppColors.primaryFixed, width: 3),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryFixed.withOpacity(0.3),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Icon(
            Icons.bolt,
            color: AppColors.primaryFixed,
            size: 48,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.calisthenicsAiCoach,
          style: AppTypography.headlineMedium.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.primaryFixed,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(9999),
          ),
          child: Text(
            l10n.versionBuild,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.poweredByAi,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.cyanAccent,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildMissionCard() {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -20,
            right: -20,
            child: Opacity(
              opacity: 0.05,
              child: Icon(
                Icons.psychology,
                size: 120,
                color: AppColors.primaryFixed,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryFixed.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.flag,
                      color: AppColors.primaryFixed,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    l10n.ourMission,
                    style: AppTypography.labelBold.copyWith(
                      color: AppColors.primaryFixed,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.missionDescription,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.onSurface,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoList() {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ..._getInfoItems(l10n).map((item) => _buildInfoTile(item)).toList(),
      ],
    );
  }

  Widget _buildInfoTile(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _handleInfoAction(item['action'] as String),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (item['color'] as Color).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    item['icon'] as IconData,
                    color: item['color'] as Color,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] as String,
                        style: AppTypography.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                      Text(
                        item['subtitle'] as String,
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.chevron_right,
                    color: AppColors.onSurfaceVariant,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialSection() {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.socialCommunity,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton('GitHub', _githubSvg, () => _launchUrl('https://github.com')),
            const SizedBox(width: AppSpacing.md),
            _buildSocialButton('X/Twitter', _xSvg, () => _launchUrl('https://x.com')),
            const SizedBox(width: AppSpacing.md),
            _buildSocialButton('Instagram', _instagramSvg, () => _launchUrl('https://instagram.com')),
            const SizedBox(width: AppSpacing.md),
            _buildSocialButton('Discord', _discordSvg, () => _launchUrl('https://discord.gg')),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(String label, String svg, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Center(
          child: Text(
            label[0],
            style: AppTypography.headlineSmall.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
            ),
          ),
        ),
      ),
    );
  }

  void _handleInfoAction(String action) {
    final l10n = AppLocalizations.of(context)!;

    switch (action) {
      case 'github':
        _launchUrl('https://github.com');
        break;
      case 'releases':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.releaseNotesComingSoon),
            backgroundColor: AppColors.primaryFixed,
          ),
        );
        break;
      case 'licenses':
        _showLicenseDialog();
        break;
      case 'terms':
        _launchUrl('https://surpass.app/terms');
        break;
    }
  }

  void _showLicenseDialog() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text(l10n.licensesTitle, style: AppTypography.headlineSmall),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _licenseItem('Flutter', 'BSD-3-Clause'),
                _licenseItem('Dio', 'MIT'),
                _licenseItem('Riverpod', 'MIT'),
                _licenseItem('GoRouter', 'BSD-3-Clause'),
                _licenseItem('Firebase', 'Apache-2.0'),
                _licenseItem('Freezed', 'MIT'),
                _licenseItem('JSON Serializable', 'BSD-3-Clause'),
                _licenseItem('Hive', 'MIT'),
                _licenseItem('Flutter Secure Storage', 'MIT'),
                _licenseItem('Google Fonts', 'Apache-2.0'),
                _licenseItem('FL Chart', 'BSD-3-Clause'),
                _licenseItem('Image Picker', 'BSD-3-Clause'),
                _licenseItem('Camera', 'BSD-3-Clause'),
                _licenseItem('Percent Indicator', 'MIT'),
                _licenseItem('Intl', 'BSD-3-Clause'),
                _licenseItem('UUID', 'MIT'),
                _licenseItem('Collection', 'BSD-3-Clause'),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.close, style: TextStyle(color: AppColors.primaryFixed)),
          ),
        ],
      ),
    );
  }

  Widget _licenseItem(String name, String license) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurface)),
          Text(license, style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  // SVG placeholders - in production, use actual SVG assets
  static const String _githubSvg = '''
    <svg viewBox="0 0 24 24" fill="currentColor">
      <path d="M12 0C5.374 0 0 5.373 0 12c0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23A11.509 11.509 0 0112 5.803c1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 1.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576C20.566 21.797 24 17.3 24 12c0-6.627-5.373-12-12-12z"/>
    </svg>
  ''';

  static const String _xSvg = '''
    <svg viewBox="0 0 24 24" fill="currentColor">
      <path d="M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z"/>
    </svg>
  ''';

  static const String _instagramSvg = '''
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <rect x="2" y="2" width="20" height="20" rx="5" ry="5"/>
      <path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"/>
      <line x1="17.5" y1="6.5" x2="17.51" y2="6.5"/>
    </svg>
  ''';

  static const String _discordSvg = '''
    <svg viewBox="0 0 24 24" fill="currentColor">
      <path d="M20.317 4.37a19.791 19.791 0 0 0-4.885-1.515.074.074 0 0 0-.079.037c-.21.375-.442.778-.695 1.205a18.3 18.3 0 0 0-5.287 0 12.26 12.26 0 0 0-.699-1.205.077.077 0 0 0-.078-.037 19.736 19.736 0 0 0-4.886 1.515.068.068 0 0 0-.033.028C.533 9.046-.32 13.58.099 18.057a.08.08 0 0 0 .031.056 19.9 19.9 0 0 0 1.978 5.19.077.077 0 0 0 .082-.027 14.22 14.22 0 0 0 .213-.054c1.826-.59 3.726-1.267 5.669-1.447a.07.07 0 0 1 .079.032c1.767.5 3.546 1.203 5.32 1.456a.066.066 0 0 0 .064-.025 20.43 20.43 0 0 0 1.942-5.27.07.07 0 0 0-.029-.091C23.813 14.03 24.82 9.468 23.97 4.788a.061.061 0 0 0-.033-.027zM8.02 15.33c-1.183 0-2.157-1.085-2.157-2.419 0-1.333.956-2.419 2.157-2.419 1.21 0 2.176 1.096 2.157 2.42 0 1.333-.956 2.418-2.157 2.418zm7.975 0c-1.183 0-2.157-1.085-2.157-2.419 0-1.333.956-2.419 2.157-2.419 1.21 0 2.176 1.096 2.157 2.42 0 1.333-.946 2.418-2.157 2.418zm-7.988-6.99c.72 0 1.284-.589 1.284-1.312 0-.734-.564-1.322-1.284-1.322-.71 0-1.275.598-1.275 1.322 0 .723.575 1.312 1.275 1.312zm7.976 0c.72 0 1.284-.589 1.284-1.312 0-.734-.564-1.322-1.284-1.322-.71 0-1.275.598-1.275 1.322 0 .723.575 1.312 1.275 1.312z"/>
    </svg>
  ''';
}