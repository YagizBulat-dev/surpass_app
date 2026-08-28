import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/social_controller.dart';

class SocialScreen extends ConsumerStatefulWidget {
  const SocialScreen({super.key});

  @override
  ConsumerState<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends ConsumerState<SocialScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final social = ref.watch(socialControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(
              AppLocalizations.of(context)!.community,
              style: AppTypography.displayLargeMobile.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search, color: AppColors.onSurfaceVariant),
              ),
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
                _buildTabSelector(context),
                const SizedBox(height: AppSpacing.md),
                if (_selectedTab == 0) ...[
                  if (!social.hasData) ...[
                    _buildEmptyFeedPlaceholder(context),
                  ] else ...[
                    _buildWeeklyChallenge(context, social),
                    const SizedBox(height: AppSpacing.md),
                    ...social.posts.map((post) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.gutter),
                          child: _buildFeedItem(context, post),
                        )),
                  ],
                ] else if (_selectedTab == 1) ...[
                  _buildChallengesTab(context, social),
                ] else ...[
                  _buildLeaderboardTab(context),
                ],
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabSelector(BuildContext context) {
    final tabs = [
      AppLocalizations.of(context)!.feed,
      AppLocalizations.of(context)!.challenges,
      AppLocalizations.of(context)!.leaderboard,
    ];

    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.surfaceContainerHighest),
      ),
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = index == _selectedTab;

          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryFixed : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Center(
                  child: Text(
                    tab,
                    style: AppTypography.labelBold.copyWith(
                      color: isSelected
                          ? AppColors.onPrimaryFixed
                          : AppColors.secondary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmptyFeedPlaceholder(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.group_outlined,
                color: AppColors.onSurfaceVariant.withOpacity(0.4), size: 64),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.noPosts,
              style: AppTypography.headlineSmall.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.startWorkoutShare,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyChallenge(BuildContext context, SocialState social) {
    final challenge = social.challenges.isNotEmpty ? social.challenges.first : null;
    final challengeName = challenge?.name ?? AppLocalizations.of(context)!.dipsChallenge;
    final progress = challenge?.progress ?? 0.0;
    final progressPercent = (progress * 100).toInt();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.primaryFixed.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryFixed.withValues(alpha: 0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('\uD83C\uDFC6', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.weeklyChallenge,
                style: AppTypography.labelBold.copyWith(
                  color: AppColors.primaryFixed,
                  letterSpacing: 1,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            challengeName,
            style: AppTypography.headlineSmall.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.dipsProgress,
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              Text(
                '$progressPercent%',
                style: AppTypography.labelBold.copyWith(
                  color: AppColors.primaryFixed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryFixed,
                foregroundColor: AppColors.onPrimaryFixed,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: const StadiumBorder(),
              ),
              child: Text(
                AppLocalizations.of(context)!.joinChallenge,
                style: AppTypography.headlineSmall.copyWith(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedItem(BuildContext context, dynamic post) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceContainerHigh,
                ),
                child: const Icon(Icons.person,
                    color: AppColors.onSurfaceVariant, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.authorName, style: AppTypography.labelBold),
                    Text(
                      _formatTimeAgo(context, post.createdAt),
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            post.content,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.onSurface,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.surfaceContainerHighest),
          Row(
            children: [
              _buildInteractionButton(Icons.local_fire_department, '${post.likes}', false),
              const SizedBox(width: 16),
              _buildInteractionButton(Icons.comment_outlined, '${post.comments}', false),
              const SizedBox(width: 16),
              _buildInteractionButton(Icons.share_outlined, AppLocalizations.of(context)!.share, false),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTimeAgo(BuildContext context, DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return AppLocalizations.of(context)!.justNow;
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  Widget _buildChallengesTab(BuildContext context, SocialState social) {
    if (social.challenges.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.emoji_events_outlined,
                  color: AppColors.onSurfaceVariant.withOpacity(0.4), size: 64),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context)!.noActiveChallenges,
                style: AppTypography.headlineSmall.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.joinChallengeDesc,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: social.challenges.map((challenge) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(challenge.name,
                  style: AppTypography.headlineSmall.copyWith(fontSize: 16)),
              const SizedBox(height: 4),
              Text('${challenge.participants} ${AppLocalizations.of(context)!.participants}',
                  style: AppTypography.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: challenge.progress,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.primaryFixed,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${(challenge.progress * 100).toInt()}%',
                    style: AppTypography.labelBold.copyWith(
                      color: AppColors.primaryFixed,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLeaderboardTab(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.leaderboard_outlined,
                color: AppColors.onSurfaceVariant.withOpacity(0.4), size: 64),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.noLeaderboard,
              style: AppTypography.headlineSmall.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.completeWorkoutsRank,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInteractionButton(IconData icon, dynamic label, bool isActive) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
          size: 18,
        ),
        const SizedBox(width: 4),
        Text(
          label.toString(),
          style: AppTypography.labelSmall.copyWith(
            color: isActive
                ? AppColors.primaryFixed
                : AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
