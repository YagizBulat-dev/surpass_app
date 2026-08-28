import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../shared/models/workout_model.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/workout_controller.dart';

class WorkoutHubScreen extends ConsumerWidget {
  const WorkoutHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workoutState = ref.watch(workoutControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/workout/add'),
        backgroundColor: AppColors.primaryFixed,
        foregroundColor: AppColors.onPrimaryFixed,
        child: const Icon(Icons.add),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(
              AppLocalizations.of(context)!.navTraining,
              style: AppTypography.displayLargeMobile.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SliverPadding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.sm),
                _buildWeeklyAnalytics(context, workoutState),
                const SizedBox(height: AppSpacing.md),
                Text(
                  AppLocalizations.of(context)!.todaysPlan,
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.onSurfaceVariant,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                ...workoutState.weeklyWorkouts
                    .where((w) =>
                        w.scheduledDate != null &&
                        DateUtils.isSameDay(
                            w.scheduledDate, DateTime.now()))
                    .map((workout) => _buildWorkoutCard(context, ref, workout)),
                const SizedBox(height: AppSpacing.md),
                Text(
                  AppLocalizations.of(context)!.upcoming,
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.onSurfaceVariant,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                ...workoutState.weeklyWorkouts
                    .where((w) =>
                        w.scheduledDate != null &&
                        w.scheduledDate!.isAfter(DateTime.now()) &&
                        w.scheduledDate!.isBefore(DateTime.now().add(const Duration(days: 7))))
                    .map((workout) => _buildWorkoutCard(context, ref, workout)),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyAnalytics(BuildContext context, WorkoutSessionState workoutState) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    final weeklyCalories = List.filled(7, 0);
    final dailyWorkouts = List.generate(7, (_) => <WorkoutModel>[]);

    for (final w in workoutState.weeklyWorkouts) {
      if (w.scheduledDate == null) continue;
      if (w.scheduledDate!.isBefore(startOfWeek) || w.scheduledDate!.isAfter(endOfWeek)) continue;
      final dayIndex = w.scheduledDate!.weekday - 1;
      dailyWorkouts[dayIndex].add(w);
      if (w.isCompleted) {
        weeklyCalories[dayIndex] += w.estimatedCalorieBurn;
      }
    }

    final hasAnyData = weeklyCalories.any((c) => c > 0);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.weeklyAnalytics,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          if (!hasAnyData)
            _buildEmptyWeeklyPlaceholder(context)
          else ...[
            SizedBox(
              height: 150,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (weeklyCalories.reduce((a, b) => a > b ? a : b) * 1.2).clamp(100, double.infinity),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchCallback: (FlTouchEvent event, barTouchResponse) {
                      if (event is FlTapUpEvent && barTouchResponse?.spot != null) {
                        final dayIndex = barTouchResponse!.spot!.touchedBarGroupIndex;
                        _showDaySummaryBottomSheet(context, dayIndex, dailyWorkouts[dayIndex]);
                      }
                    },
                    touchTooltipData: BarTouchTooltipData(
                      tooltipBgColor: AppColors.surfaceContainerHighest,
                      tooltipPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${weeklyCalories[groupIndex]} kcal',
                          AppTypography.labelSmall.copyWith(
                            color: AppColors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final days = [
                            AppLocalizations.of(context)!.mon,
                            AppLocalizations.of(context)!.tue,
                            AppLocalizations.of(context)!.wed,
                            AppLocalizations.of(context)!.thu,
                            AppLocalizations.of(context)!.fri,
                            AppLocalizations.of(context)!.sat,
                            AppLocalizations.of(context)!.sun,
                          ];
                          final isToday = value.toInt() == now.weekday - 1;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              days[value.toInt()],
                              style: AppTypography.labelSmall.copyWith(
                                color: isToday
                                    ? AppColors.primaryFixed
                                    : AppColors.onSurfaceVariant,
                                fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                                fontSize: 10,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                  barGroups: List.generate(7, (index) {
                    final isToday = index == now.weekday - 1;
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: weeklyCalories[index].toDouble(),
                          color: isToday
                              ? AppColors.primaryFixed
                              : AppColors.surfaceContainerHighest,
                          width: 20,
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4)),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAnalyticStat(
                  AppLocalizations.of(context)!.calories, '${workoutState.totalCaloriesBurned}', AppLocalizations.of(context)!.kcal),
              _buildAnalyticStat(
                  AppLocalizations.of(context)!.active, '${workoutState.totalActiveMinutes}', AppLocalizations.of(context)!.min),
              _buildAnalyticStat(
                  AppLocalizations.of(context)!.sessions,
                  '${workoutState.weeklyWorkouts.where((w) => w.isCompleted).length}',
                  ''),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyWeeklyPlaceholder(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bar_chart,
                color: AppColors.onSurfaceVariant.withOpacity(0.4), size: 40),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.noDataWeek,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppLocalizations.of(context)!.completeWorkoutSee,
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.onSurfaceVariant.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDaySummaryBottomSheet(BuildContext context, int dayIndex, List<WorkoutModel> dayWorkouts) {
    final days = [
      AppLocalizations.of(context)!.mon,
      AppLocalizations.of(context)!.tue,
      AppLocalizations.of(context)!.wed,
      AppLocalizations.of(context)!.thu,
      AppLocalizations.of(context)!.fri,
      AppLocalizations.of(context)!.sat,
      AppLocalizations.of(context)!.sun,
    ];

    final totalCal = dayWorkouts.where((w) => w.isCompleted).fold(0, (sum, w) => sum + w.estimatedCalorieBurn);
    final totalMin = dayWorkouts.where((w) => w.isCompleted).fold(0, (sum, w) => sum + w.estimatedDurationMinutes);

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${days[dayIndex]} — ${AppLocalizations.of(context)!.daySummary}',
              style: AppTypography.headlineSmall.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            if (dayWorkouts.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    AppLocalizations.of(context)!.noWorkoutsScheduled,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            else ...[
              Row(
                children: [
                  _buildAnalyticStat(
                      AppLocalizations.of(context)!.totalCalories, '$totalCal', AppLocalizations.of(context)!.kcal),
                  const SizedBox(width: 24),
                  _buildAnalyticStat(
                      AppLocalizations.of(context)!.active, '$totalMin', AppLocalizations.of(context)!.min),
                  const SizedBox(width: 24),
                  _buildAnalyticStat(
                      AppLocalizations.of(context)!.sessions, '${dayWorkouts.where((w) => w.isCompleted).length}', ''),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(color: AppColors.outlineVariant),
              const SizedBox(height: 8),
              ...dayWorkouts.map((w) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(
                      w.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: w.isCompleted ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            w.name,
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.onSurface,
                              decoration: w.isCompleted ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          Text(
                            '${w.estimatedDurationMinutes} min · ${w.estimatedCalorieBurn} kcal',
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
            ],
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticStat(String label, String value, String unit) {
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.headlineSmall.copyWith(
            color: AppColors.primaryFixed,
          ),
        ),
        Text(
          '$label ${unit.isNotEmpty ? '($unit)' : ''}',
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, WorkoutModel workout) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text(l10n.deleteWorkout, style: AppTypography.headlineSmall),
        content: Text(l10n.confirmDeleteWorkout, style: AppTypography.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel, style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant)),
          ),
          TextButton(
            onPressed: () {
              ref.read(workoutControllerProvider.notifier).deleteWorkout(workout.id);
              Navigator.of(context).pop();
            },
            child: Text(l10n.delete, style: AppTypography.bodyMedium.copyWith(color: AppColors.coralAccent)),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard(
      BuildContext context, WidgetRef ref, WorkoutModel workout) {
    final difficultyColors = {
      Difficulty.beginner: AppColors.primaryFixed,
      Difficulty.intermediate: AppColors.cyanAccent,
      Difficulty.advanced: AppColors.coralAccent,
    };

    return GestureDetector(
      onTap: () {
        if (!workout.isCompleted && workout.exercises.isNotEmpty) {
          final warning = ref.read(workoutControllerProvider.notifier).startWorkout(workout);
          context.push('/workout/active');
          if (warning != null && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(warning), backgroundColor: AppColors.coralAccent),
            );
          }
        }
      },
      child: Opacity(
        opacity: workout.isCompleted ? 0.6 : 1.0,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: (difficultyColors[workout.difficulty] ??
                        AppColors.primaryFixed)
                    .withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                workout.isCompleted
                    ? Icons.check_circle
                    : Icons.fitness_center,
                color: workout.isCompleted
                    ? AppColors.primaryFixed
                    : (difficultyColors[workout.difficulty] ??
                        AppColors.primaryFixed),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workout.name,
                    style: AppTypography.headlineSmall.copyWith(
                      fontSize: 14,
                      decoration: workout.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  Text(
                    workout.focus,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.schedule,
                        color: AppColors.onSurfaceVariant, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${workout.estimatedDurationMinutes} min',
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.local_fire_department,
                        color: AppColors.coralAccent, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${workout.estimatedCalorieBurn} kcal',
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => _confirmDelete(context, ref, workout),
              child: const Icon(Icons.delete_outline,
                  color: AppColors.onSurfaceVariant, size: 20),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
