import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_model.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/body_composition_card.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  File? _avatarImage;
  final _imagePicker = ImagePicker();

  Future<void> _pickImage() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 80,
    );

    if (picked != null) {
      setState(() {
        _avatarImage = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final user = authState.valueOrNull;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(
              AppLocalizations.of(context)!.athleteProfile,
              style: AppTypography.headlineSmall.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () => context.push('/settings'),
                icon: const Icon(Icons.settings,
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
                _buildProfileHeader(user),
                const SizedBox(height: AppSpacing.md),
                _buildBodyProfile(user),
                const SizedBox(height: AppSpacing.md),
                const BodyCompositionCard(),
                const SizedBox(height: AppSpacing.md),
                _buildAchievements(user),
                const SizedBox(height: AppSpacing.md),
                _buildSkillProgress(),
                const SizedBox(height: AppSpacing.md),
                _buildIntegrations(),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(UserModel? user) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: _pickImage,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryFixed, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryFixed.withOpacity(0.3),
                    blurRadius: 15,
                  ),
                ],
              ),
              child: ClipOval(
                child: _avatarImage != null
                    ? Image.file(
                        _avatarImage!,
                        fit: BoxFit.cover,
                        width: 96,
                        height: 96,
                      )
                    : Container(
                        color: AppColors.surfaceContainerHigh,
                        child: const Icon(Icons.person,
                            color: AppColors.onSurfaceVariant, size: 48),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!.tapChangePhoto,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user?.displayName ?? AppLocalizations.of(context)!.athlete,
            style: AppTypography.displayLargeMobile.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primaryFixed,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, color: AppColors.onPrimaryFixed, size: 16),
                const SizedBox(width: 4),
                Text(
                  AppLocalizations.of(context)!.levelLabel(user?.level ?? 1),
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.onPrimaryFixed,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStat('${user?.totalWorkouts ?? 0}', AppLocalizations.of(context)!.workoutsStat),
              Container(
                width: 1,
                height: 32,
                color: AppColors.surfaceContainerHighest,
              ),
              _buildStat('${user?.streakDays ?? 0}-Day', AppLocalizations.of(context)!.streakStat),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBodyProfile(UserModel? user) {
    final biometrics = user?.biometrics;
    final training = user?.trainingProfile;
    final supplements = user?.supplements ?? [];

    String genderLabel(Gender g) {
      switch (g) {
        case Gender.male: return AppLocalizations.of(context)!.male;
        case Gender.female: return AppLocalizations.of(context)!.female;
        case Gender.other: return AppLocalizations.of(context)!.other;
      }
    }

    String focusLabel(TrainingFocus f) {
      switch (f) {
        case TrainingFocus.calisthenics: return AppLocalizations.of(context)!.calisthenics;
        case TrainingFocus.bodybuilding: return AppLocalizations.of(context)!.bodybuilding;
        case TrainingFocus.hybrid: return AppLocalizations.of(context)!.hybridCrossfit;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppLocalizations.of(context)!.bodyProfile,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.onSurfaceVariant,
                letterSpacing: 1.5,
              ),
            ),
            GestureDetector(
              onTap: () => context.push('/edit-biometrics'),
              child: Text(
                AppLocalizations.of(context)!.edit,
                style: AppTypography.labelBold.copyWith(
                  color: AppColors.primaryFixed,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            children: [
              _buildProfileRow(AppLocalizations.of(context)!.gender, biometrics != null ? genderLabel(biometrics.gender) : '—'),
              const Divider(color: AppColors.surfaceContainerHighest, height: 24),
              _buildProfileRow(AppLocalizations.of(context)!.age, biometrics != null && biometrics.age > 0 ? '${biometrics.age} years' : '—'),
              const Divider(color: AppColors.surfaceContainerHighest, height: 24),
              _buildProfileRow(AppLocalizations.of(context)!.height, biometrics != null && biometrics.heightCm > 0 ? '${biometrics.heightCm} cm' : '—'),
              const Divider(color: AppColors.surfaceContainerHighest, height: 24),
              _buildProfileRow(AppLocalizations.of(context)!.weightLabel, biometrics != null && biometrics.weightKg > 0 ? '${biometrics.weightKg} kg' : '—'),
              const Divider(color: AppColors.surfaceContainerHighest, height: 24),
              _buildProfileRow(AppLocalizations.of(context)!.trainingFocus, training != null ? focusLabel(training.focus) : '—'),
              const Divider(color: AppColors.surfaceContainerHighest, height: 24),
              _buildProfileRow(AppLocalizations.of(context)!.experience, training != null ? '${training.experienceYears} years' : '—'),
              if (supplements.isNotEmpty) ...[
                const Divider(color: AppColors.surfaceContainerHighest, height: 24),
                _buildProfileRow(AppLocalizations.of(context)!.supplements, supplements.join(', ')),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => context.push('/edit-training-profile'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              side: const BorderSide(color: AppColors.primaryFixed),
            ),
            child: Text(
              AppLocalizations.of(context)!.editTrainingSupps,
              style: AppTypography.labelBold.copyWith(color: AppColors.primaryFixed),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
        ),
        Expanded(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            textAlign: TextAlign.end,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.headlineSmall.copyWith(
            color: AppColors.primaryFixed,
          ),
        ),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievements(UserModel? user) {
    final achievements = user?.achievements ?? [];
    final unlockedCount = achievements.where((a) => a.isUnlocked).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.achievementsTitle(unlockedCount, achievements.length),
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: achievements.isEmpty
              ? Center(
                  child: Text(
                    AppLocalizations.of(context)!.noAchievements,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.onSurfaceVariant.withOpacity(0.5),
                    ),
                  ),
                )
              : ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: achievements.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final achievement = achievements[index];
                    final isUnlocked = achievement.isUnlocked;
                    final iconData = _getAchievementIcon(achievement.iconName);

                    return Opacity(
                      opacity: isUnlocked ? 1.0 : 0.5,
                      child: Container(
                        width: 80,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                          border: Border.all(
                            color: isUnlocked
                                ? _getTierColor(achievement.tier)
                                : AppColors.surfaceContainerHighest,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              iconData,
                              color: isUnlocked
                                  ? _getTierColor(achievement.tier)
                                  : AppColors.onSurfaceVariant,
                              size: 28,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              achievement.title,
                              style: AppTypography.labelSmall.copyWith(
                                color: isUnlocked
                                    ? AppColors.onSurface
                                    : AppColors.onSurfaceVariant,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                            ),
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

  Color _getTierColor(dynamic tier) {
    switch (tier?.name) {
      case 'bronze':
        return const Color(0xFFCD7F32);
      case 'silver':
        return const Color(0xFFC0C0C0);
      case 'gold':
        return const Color(0xFFFFD700);
      case 'platinum':
        return const Color(0xFFE5E4E2);
      default:
        return AppColors.primaryFixed;
    }
  }

  IconData _getAchievementIcon(String iconName) {
    switch (iconName) {
      case 'fitness_center':
        return Icons.fitness_center;
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'emoji_events':
        return Icons.emoji_events;
      case 'psychology':
        return Icons.psychology;
      case 'military_tech':
        return Icons.military_tech;
      case 'star':
        return Icons.star;
      default:
        return Icons.emoji_events;
    }
  }

  Widget _buildSkillProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.targetSkills,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Consumer(
          builder: (context, ref, _) {
            final authState = ref.watch(authControllerProvider);
            final user = authState.valueOrNull;
            final skills = user?.targetSkills ?? [];

            if (skills.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  border: Border.all(color: AppColors.surfaceContainerHighest),
                ),
                child: Center(
                  child: Text(
                    AppLocalizations.of(context)!.noTargetSkills,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.onSurfaceVariant.withOpacity(0.5),
                    ),
                  ),
                ),
              );
            }

            return Column(
              children: skills.map((skill) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.fitness_center, color: AppColors.primaryFixed, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          skill,
                          style: AppTypography.headlineSmall.copyWith(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildIntegrations() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.integrations,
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
            children: [
              _buildIntegrationRow(
                Icons.health_and_safety,
                AppLocalizations.of(context)!.appleHealth,
                true,
              ),
              const Divider(
                  height: 1, indent: 16, endIndent: 16,
                  color: AppColors.surfaceContainerHighest),
              _buildIntegrationRow(
                Icons.fitness_center,
                AppLocalizations.of(context)!.googleFit,
                true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIntegrationRow(IconData icon, String label, bool connected) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: connected
                  ? AppColors.primaryFixed.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: connected
                    ? AppColors.primaryFixed
                    : AppColors.surfaceContainerHighest,
              ),
            ),
            child: Text(
              connected ? AppLocalizations.of(context)!.connected : AppLocalizations.of(context)!.disconnect,
              style: AppTypography.labelBold.copyWith(
                color:
                    connected ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
