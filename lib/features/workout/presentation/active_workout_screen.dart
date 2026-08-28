import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../shared/models/workout_model.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/workout_controller.dart';

class ActiveWorkoutScreen extends ConsumerStatefulWidget {
  const ActiveWorkoutScreen({super.key});

  @override
  ConsumerState<ActiveWorkoutScreen> createState() =>
      _ActiveWorkoutScreenState();
}

class _ActiveWorkoutScreenState extends ConsumerState<ActiveWorkoutScreen> {
  late final Stream<int> _timerStream;

  @override
  void initState() {
    super.initState();
    _timerStream = Stream.periodic(const Duration(seconds: 1), (i) => i + 1);
  }

  @override
  Widget build(BuildContext context) {
    final workoutState = ref.watch(workoutControllerProvider);
    final workout = workoutState.activeWorkout;

    if (workout == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: Text(AppLocalizations.of(context)!.noActiveWorkout)),
      );
    }

    final currentExercise = workout.exercises.isNotEmpty
        ? workout.exercises[workoutState.currentExerciseIndex.clamp(
            0, workout.exercises.length - 1)]
        : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildTopBar(context, workout.name, workoutState),
          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.sm),
                  _buildRestTimer(workoutState),
                  const SizedBox(height: AppSpacing.md),
                  _buildAiInsight(context),
                  const SizedBox(height: AppSpacing.md),
                  if (currentExercise != null) ...[
                    _buildExerciseCard(currentExercise),
                    const SizedBox(height: AppSpacing.md),
                    _buildSetTracker(
                        currentExercise, workoutState, ref),
                  ],
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          ),
          _buildBottomAction(ref, workoutState),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildTopBar(
      BuildContext context, String title, WorkoutSessionState state) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: AppSpacing.marginMobile,
        right: AppSpacing.marginMobile,
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurface),
            padding: EdgeInsets.zero,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.headlineSmall.copyWith(
                    fontStyle: FontStyle.italic,
                    color: AppColors.primaryFixed,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          StreamBuilder<int>(
            stream: _timerStream,
            builder: (context, snapshot) {
              final seconds = snapshot.data ?? 0;
              final minutes = seconds ~/ 60;
              final secs = seconds % 60;
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.cyanAccent.withOpacity(0.3),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.cyanAccent.withOpacity(0.1),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Text(
                  '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}',
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.cyanAccent,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRestTimer(WorkoutSessionState state) {
    if (!state.isResting) return const SizedBox.shrink();

    final minutes = state.restTimerSeconds ~/ 60;
    final seconds = state.restTimerSeconds % 60;
    final progress = state.restTimerSeconds / 90;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.cyanAccent.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyanAccent.withOpacity(0.1),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context)!.restTimer,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.cyanAccent,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  strokeWidth: 8,
                  backgroundColor: AppColors.surfaceContainerHighest,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.cyanAccent),
                  strokeCap: StrokeCap.round,
                ),
                Text(
                  '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
                  style: AppTypography.displayLargeMobile.copyWith(
                    color: AppColors.cyanAccent,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () =>
                ref.read(workoutControllerProvider.notifier).skipRest(),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                AppLocalizations.of(context)!.skipRest,
                style: AppTypography.labelBold.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAiInsight(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border(
          left: BorderSide(color: AppColors.cyanAccent, width: 3),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.cyanAccent.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.psychology,
              color: AppColors.cyanAccent,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.aiInsightDips,
              style: AppTypography.bodyMedium.copyWith(
                fontSize: 13,
                color: AppColors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(ExerciseModel exercise) {
    final completedSets =
        exercise.sets.where((s) => s.isCompleted).length;

    return GestureDetector(
      onTap: () => context.push('/workout/exercise/${exercise.id}', extra: exercise),
      child: Container(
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  exercise.name.toUpperCase(),
                  style: AppTypography.headlineSmall.copyWith(
                    fontStyle: FontStyle.italic,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Set $completedSets of ${exercise.sets.length}',
                    style: AppTypography.labelBold.copyWith(
                      color: AppColors.primaryFixed,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: exercise.muscleGroups.map<Widget>((group) {
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    group,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 10,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSetTracker(
      ExerciseModel exercise, WorkoutSessionState state, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Text(AppLocalizations.of(context)!.set,
                      style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurfaceVariant, fontSize: 12))),
              Expanded(
                  child: Text(AppLocalizations.of(context)!.weight,
                      style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurfaceVariant, fontSize: 12))),
              Expanded(
                  child: Text(AppLocalizations.of(context)!.reps,
                      style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurfaceVariant, fontSize: 12))),
              Expanded(
                  child: Text(AppLocalizations.of(context)!.status,
                      style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurfaceVariant, fontSize: 12))),
            ],
          ),
          const Divider(color: AppColors.surfaceContainerHighest),
          ...exercise.sets.asMap().entries.map((entry) {
            final index = entry.key;
            final set = entry.value;
            final isCurrentSet = index == state.currentSetIndex && !set.isCompleted;

            return Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: isCurrentSet
                  ? BoxDecoration(
                      color: AppColors.cyanAccent.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: AppColors.cyanAccent.withOpacity(0.3)),
                    )
                  : null,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${set.setNumber}',
                      style: AppTypography.bodyMedium.copyWith(
                        color: set.isCompleted
                            ? AppColors.primaryFixed
                            : AppColors.onSurface,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      set.isCompleted
                          ? '${set.weightKg.toInt()} kg'
                          : '${set.weightKg.toInt()}',
                      style: AppTypography.bodyMedium.copyWith(
                        color: set.isCompleted
                            ? AppColors.primaryFixed
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      set.isCompleted
                          ? '${set.completedReps ?? set.targetReps}'
                          : '${set.targetReps}',
                      style: AppTypography.bodyMedium.copyWith(
                        color: set.isCompleted
                            ? AppColors.primaryFixed
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Icon(
                      set.isCompleted
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: set.isCompleted
                          ? AppColors.primaryFixed
                          : AppColors.onSurfaceVariant,
                      size: 20,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBottomAction(WidgetRef ref, WorkoutSessionState state) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.marginMobile),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            ref.read(workoutControllerProvider.notifier).logSet();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryFixed,
            foregroundColor: AppColors.onPrimaryFixed,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: const StadiumBorder(),
            elevation: 0,
          ),
          child: Text(
            AppLocalizations.of(context)!.logSetRest,
            style: AppTypography.headlineSmall.copyWith(fontSize: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, AppLocalizations.of(context)!.navHome, false, () => context.go('/dashboard')),
            _navItem(Icons.fitness_center, AppLocalizations.of(context)!.navTraining, true, () {}),
            _navItem(Icons.insights_outlined, AppLocalizations.of(context)!.navInsights, false, () => context.go('/insights')),
            _navItem(Icons.groups_outlined, AppLocalizations.of(context)!.navSocial, false, () => context.go('/nutrition')),
            _navItem(Icons.person_outline, AppLocalizations.of(context)!.navProfile, false, () => context.go('/profile')),
          ],
        ),
      ),
    );
  }

  Widget _navItem(
      IconData icon, String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              color: isActive ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
              size: 24),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: isActive
                  ? AppColors.primaryFixed
                  : AppColors.onSurfaceVariant,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
