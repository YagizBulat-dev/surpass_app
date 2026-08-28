import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../features/daily_stats/controllers/daily_stats_notifier.dart';
import '../../../features/workout/controllers/workout_controller.dart';
import '../../../features/hydration/controllers/hydration_controller.dart';
import '../../../features/hydration/presentation/hydration_ring.dart';
import '../../../features/hydration/presentation/hydration_quick_buttons.dart';
import '../../../shared/models/daily_stats_entry.dart';
import 'widgets/calorie_ring.dart';
import 'widgets/macro_bar.dart';
import 'widgets/streak_badge.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyStats = ref.watch(dailyStatsNotifierProvider);
    final workoutState = ref.watch(workoutControllerProvider);
    final hydrationState = ref.watch(hydrationControllerProvider);
    final entry = dailyStats.entry;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            expandedHeight: 85,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(
                  left: AppSpacing.marginMobile,
                  right: AppSpacing.marginMobile,
                  top: 36,
                  bottom: 12),
              title: _buildHeader(context, l10n, entry),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _buildAiInsightCard(context, l10n, entry),
                const SizedBox(height: AppSpacing.md),
                _buildBentoGrid(context, l10n, entry, workoutState),
                const SizedBox(height: AppSpacing.md),
                _buildSecondaryStats(context, l10n, entry, hydrationState),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n, DailyStatsEntry entry) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: ClipOval(
            child: Container(
              color: AppColors.surfaceContainerHigh,
              child: const Icon(Icons.person, color: AppColors.onSurfaceVariant),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.welcomeBack,
                style: AppTypography.headlineSmall.copyWith(fontSize: 14),
              ),
              StreakBadge(days: 0),
            ],
          ),
        ),
        IconButton(
          onPressed: () => context.push('/settings'),
          icon: const Icon(Icons.settings, color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildAiInsightCard(BuildContext context, AppLocalizations l10n, DailyStatsEntry entry) {
    final remaining = entry.calorieGoal - entry.caloriesConsumed - entry.caloriesBurned;
    final insight = entry.aiInsight;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.cyanAccent, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyanAccent.withOpacity(0.15),
            blurRadius: 15,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryFixed.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primaryFixed.withOpacity(0.2),
              ),
            ),
            child: const Icon(
              Icons.psychology,
              color: AppColors.primaryFixed,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.aiCoachInsights,
                  style: AppTypography.headlineSmall.copyWith(
                    color: AppColors.primaryFixedDim,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  (insight?.isNotEmpty ?? false)
                      ? insight!
                      : l10n.remainingCaloriesLabel(remaining),
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBentoGrid(BuildContext context, AppLocalizations l10n, DailyStatsEntry entry, WorkoutSessionState? workoutState) {
    return Column(
      children: [
        _buildMacroCard(context, l10n, entry),
        const SizedBox(height: AppSpacing.gutter),
        _buildWorkoutCard(context, l10n, entry, workoutState),
      ],
    );
  }

  Widget _buildMacroCard(BuildContext context, AppLocalizations l10n, DailyStatsEntry entry) {
    final progress = entry.calorieGoal > 0 ? entry.caloriesConsumed / entry.calorieGoal : 0.0;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.macroProgress,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Center(
            child: CalorieRing(
              progress: progress.clamp(0.0, 1.0),
              consumed: entry.caloriesConsumed,
              goal: entry.calorieGoal,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          MacroBar(
            label: l10n.protein,
            current: entry.proteinG,
            goal: 180,
            unit: 'g',
            color: AppColors.primaryFixed,
          ),
          const SizedBox(height: AppSpacing.sm),
          MacroBar(
            label: l10n.carbs,
            current: entry.carbsG,
            goal: 280,
            unit: 'g',
            color: AppColors.primaryFixed.withOpacity(0.7),
          ),
          const SizedBox(height: AppSpacing.sm),
          MacroBar(
            label: l10n.fat,
            current: entry.fatG,
            goal: 65,
            unit: 'g',
            color: AppColors.primaryFixed.withOpacity(0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard(BuildContext context, AppLocalizations l10n, DailyStatsEntry entry, WorkoutSessionState? workoutState) {
    final hasWorkoutToday = entry.workoutCompleted;
    final workoutName = entry.lastWorkoutName.isNotEmpty ? entry.lastWorkoutName : l10n.noWorkoutToday;
    final duration = entry.lastWorkoutDuration;
    final burned = entry.caloriesBurned;

    return Container(
      height: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: AppColors.surfaceContainerHigh,
              child: const Center(
                child: Icon(
                  Icons.fitness_center,
                  color: AppColors.onSurfaceVariant,
                  size: 64,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.background.withOpacity(0.8),
                    AppColors.background,
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: hasWorkoutToday ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        hasWorkoutToday ? l10n.completed : l10n.featuredSession,
                        style: AppTypography.labelBold.copyWith(
                          color: hasWorkoutToday ? AppColors.onPrimaryFixed : AppColors.surface,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      workoutName,
                      style: AppTypography.displayLargeMobile.copyWith(
                        color: AppColors.onSurface,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (duration > 0) ...[
                          const Icon(Icons.schedule,
                              color: AppColors.primaryFixed, size: 16),
                          const SizedBox(width: 4),
                          Text('${duration}${l10n.mins}',
                              style: AppTypography.labelSmall.copyWith(
                                  color: AppColors.onSurface)),
                          const SizedBox(width: 16),
                        ],
                        if (burned > 0) ...[
                          const Icon(Icons.local_fire_department,
                              color: AppColors.primaryFixed, size: 16),
                          const SizedBox(width: 4),
                          Text('${burned} kcal',
                              style: AppTypography.labelSmall.copyWith(
                                  color: AppColors.onSurface)),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => context.push('/workout'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryFixed,
                          foregroundColor: AppColors.onPrimaryFixed,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: const StadiumBorder(),
                          elevation: 0,
                          shadowColor:
                              AppColors.primaryFixed.withOpacity(0.3),
                        ).copyWith(
                          overlayColor:
                              WidgetStateProperty.resolveWith((states) {
                            if (states.contains(WidgetState.pressed)) {
                              return AppColors.primaryFixedDim
                                  .withOpacity(0.5);
                            }
                            return null;
                          }),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              l10n.startWorkout,
                              style: AppTypography.headlineSmall.copyWith(
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.play_arrow, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryStats(BuildContext context, AppLocalizations l10n, DailyStatsEntry entry, HydrationState hydrationState) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatTile(
                Icons.local_fire_department,
                l10n.caloriesBurned,
                '${entry.caloriesBurned}',
                'kcal',
              ),
            ),
            const SizedBox(width: AppSpacing.gutter),
            Expanded(
              child: _buildStatTile(
                Icons.timer,
                l10n.activeMinutes,
                '${entry.activeMinutes}',
                l10n.mins,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.gutter),
        _buildHydrationCard(context, l10n, hydrationState),
        const SizedBox(height: AppSpacing.gutter),
        Row(
          children: [
            Expanded(
              child: _buildStatTile(
                Icons.calculate,
                l10n.netCalories,
                '${entry.caloriesConsumed - entry.caloriesBurned}',
                'kcal',
              ),
            ),
            const SizedBox(width: AppSpacing.gutter),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildStatTile(IconData icon, String label, String value, String unit) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: AppColors.onSurfaceVariant, size: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              RichText(
                text: TextSpan(
                  style: AppTypography.headlineSmall,
                  children: [
                    TextSpan(text: value),
                    TextSpan(
                      text: ' $unit',
                      style: AppTypography.labelSmall.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHydrationCard(BuildContext context, AppLocalizations l10n, HydrationState hydrationState) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.hydration,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              HydrationRing(
                progress: hydrationState.progress,
                consumedLiters: hydrationState.intakeLiters,
                goalLiters: hydrationState.goalLiters,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hydrationState.isComplete)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.cyanAccent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          l10n.hydrationGoalMet,
                          style: AppTypography.labelBold.copyWith(
                            color: AppColors.cyanAccent,
                            fontSize: 11,
                          ),
                        ),
                      )
                    else
                      Text(
                        l10n.hydrationRemaining(
                          hydrationState.remainingLiters.toStringAsFixed(1),
                        ),
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.onSurface,
                          fontSize: 13,
                        ),
                      ),
                    const SizedBox(height: AppSpacing.sm),
                    HydrationQuickButtons(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
