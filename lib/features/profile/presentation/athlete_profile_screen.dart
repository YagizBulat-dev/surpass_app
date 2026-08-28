import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/achievement_model.dart';
import '../../../l10n/app_localizations.dart';

class AthleteProfileScreen extends ConsumerStatefulWidget {
  const AthleteProfileScreen({super.key});

  @override
  ConsumerState<AthleteProfileScreen> createState() => _AthleteProfileScreenState();
}

class _AthleteProfileScreenState extends ConsumerState<AthleteProfileScreen> {
  static const _skillProgressMap = <String, double>{
    'Handstand Push-Up': 0.85,
    'Bar Muscle-Up': 0.60,
    'Full Planche': 0.0,
  };

  static const _skillColors = <String, Color>{
    'Handstand Push-Up': AppColors.primaryFixed,
    'Bar Muscle-Up': AppColors.cyanAccent,
    'Full Planche': AppColors.onSurfaceVariant,
  };

  static const _skillLabels = <String, String>{
    'Handstand Push-Up': 'nearlyUnlocked',
    'Bar Muscle-Up': 'intermediatePhase',
    'Full Planche': 'requiresLevel15',
  };

  static const _tierColors = <AchievementTier, Color>{
    AchievementTier.bronze: AppColors.onSurfaceVariant,
    AchievementTier.silver: AppColors.surfaceContainerHigh,
    AchievementTier.gold: AppColors.primaryFixed,
    AchievementTier.platinum: AppColors.cyanAccent,
  };

  static const _iconMap = <String, IconData>{
    'fitness_center': Icons.fitness_center,
    'local_fire_department': Icons.local_fire_department,
    'emoji_events': Icons.emoji_events,
    'psychology': Icons.psychology,
    'military_tech': Icons.military_tech,
    'star': Icons.star,
    'bolt': Icons.bolt,
    'workspace_premium': Icons.workspace_premium,
    'self_improvement': Icons.self_improvement,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authControllerProvider).valueOrNull;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(
              l10n.athleteProfile,
              style: AppTypography.headlineSmall.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings, color: AppColors.onSurfaceVariant),
                onPressed: () => context.push('/settings'),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.sm),
                _buildProfileHeader(user, l10n),
                const SizedBox(height: AppSpacing.md),
                _buildStatsGrid(user, l10n),
                const SizedBox(height: AppSpacing.md),
                _buildAchievementsSection(user, l10n),
                const SizedBox(height: AppSpacing.md),
                _buildSkillProgressSection(user, l10n),
                const SizedBox(height: AppSpacing.md),
                _buildIntegrationsSection(l10n),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(dynamic user, AppLocalizations l10n) {
    final hasAvatar = user?.avatarUrl != null && (user!.avatarUrl as String).isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.primaryFixed, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryFixed.withOpacity(0.15),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryFixed, width: 3),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryFixed.withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.surfaceContainerHigh,
              backgroundImage: hasAvatar ? NetworkImage(user!.avatarUrl as String) : null,
              child: hasAvatar
                  ? null
                  : const Icon(Icons.person, size: 40, color: AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            user?.displayName ?? l10n.athlete,
            style: AppTypography.displayLargeMobile.copyWith(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryFixed,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.workspace_premium, color: AppColors.primaryFixed, size: 16),
                const SizedBox(width: 6),
                Text(
                  l10n.levelLabel(user?.level ?? 1),
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.primaryFixed,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(dynamic user, AppLocalizations l10n) {
    final stats = [
      {'label': l10n.workouts, 'value': '${user?.totalWorkouts ?? 0}', 'icon': Icons.fitness_center},
      {'label': l10n.dayStreakLabel, 'value': '${user?.streakDays ?? 0}', 'icon': Icons.local_fire_department},
      {'label': l10n.skills, 'value': '${user?.targetSkills.length ?? 0}', 'icon': Icons.emoji_events},
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Column(
              children: [
                Text(
                  stat['value'] as String,
                  style: AppTypography.headlineMedium.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat['label'] as String,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAchievementsSection(dynamic user, AppLocalizations l10n) {
    final achievements = user?.achievements ?? <AchievementModel>[];
    final unlockedCount = achievements.where((a) => a.isUnlocked).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.achievementsTitle(unlockedCount, achievements.length),
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (achievements.isEmpty)
          SizedBox(
            height: 100,
            child: Center(
              child: Text(
                l10n.noAchievements,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: achievements.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final a = achievements[index];
                final isUnlocked = a.isUnlocked;
                final tierColor = _tierColors[a.tier] ?? AppColors.onSurfaceVariant;
                final iconData = _iconMap[a.iconName] ?? Icons.emoji_events;

                return Opacity(
                  opacity: isUnlocked ? 1.0 : 0.4,
                  child: Container(
                    width: 140,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: isUnlocked
                          ? AppColors.surfaceContainerHighest
                          : AppColors.surfaceContainerLow.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(
                        color: isUnlocked ? tierColor : AppColors.surfaceVariant,
                        width: isUnlocked ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(iconData, size: 32, color: tierColor),
                        const SizedBox(height: 8),
                        Expanded(
                          child: Text(
                            a.title,
                            style: AppTypography.labelSmall.copyWith(
                              color: isUnlocked ? AppColors.onSurface : AppColors.onSurfaceVariant.withOpacity(0.5),
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (!isUnlocked) ...[
                          const SizedBox(height: 4),
                          Icon(Icons.lock, size: 16, color: AppColors.onSurfaceVariant.withOpacity(0.5)),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildSkillProgressSection(dynamic user, AppLocalizations l10n) {
    final targetSkills = user?.targetSkills ?? <String>[];
    final userLevel = user?.level ?? 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.info_outline, size: 18, color: AppColors.primaryFixed),
            const SizedBox(width: 6),
            Text(
              l10n.targetSkillProgress,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.primaryFixed,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        if (targetSkills.isEmpty)
          Text(
            l10n.noTargetSkills,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          )
        else
          ...targetSkills.map((skillName) {
            final progress = _skillProgressMap[skillName] ?? 0.0;
            final color = _skillColors[skillName] ?? AppColors.primaryFixed;
            final labelKey = _skillLabels[skillName];
            String label;
            if (labelKey == 'nearlyUnlocked') {
              label = l10n.nearlyUnlocked;
            } else if (labelKey == 'intermediatePhase') {
              label = l10n.intermediatePhase;
            } else {
              label = l10n.requiresLevel15;
            }
            final isLocked = progress == 0.0;

            return _buildSkillCard(
              name: skillName,
              progress: progress,
              label: label,
              color: color,
              isLocked: isLocked,
            );
          }),
      ],
    );
  }

  Widget _buildSkillCard({
    required String name,
    required double progress,
    required String label,
    required Color color,
    required bool isLocked,
  }) {
    return Opacity(
      opacity: isLocked ? 0.5 : 1.0,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isLocked ? AppColors.surfaceContainerLow : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isLocked ? AppColors.surfaceVariant : color,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: AppTypography.headlineSmall.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isLocked ? AppColors.onSurfaceVariant.withOpacity(0.5) : AppColors.onSurface,
                    ),
                  ),
                ),
                if (isLocked)
                  Icon(Icons.lock, color: AppColors.onSurfaceVariant.withOpacity(0.5), size: 20),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Stack(
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  height: 8,
                  width: MediaQuery.of(context).size.width * 0.75 * progress,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    gradient: LinearGradient(
                      colors: [color, color.withOpacity(0.7)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.5),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${(progress * 100).toInt()}% - $label',
              style: AppTypography.labelSmall.copyWith(
                color: isLocked ? AppColors.onSurfaceVariant.withOpacity(0.5) : color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntegrationsSection(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.integrations,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(child: _buildIntegrationCard('Apple Health', Icons.favorite, true, l10n)),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: _buildIntegrationCard('Google Fit', Icons.fitbit, true, l10n)),
          ],
        ),
      ],
    );
  }

  Widget _buildIntegrationCard(String name, IconData icon, bool connected, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: connected ? AppColors.primaryFixed : AppColors.onSurfaceVariant, size: 24),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            name,
            style: AppTypography.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            connected ? l10n.connected : l10n.disconnected,
            style: AppTypography.labelSmall.copyWith(
              color: connected ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
