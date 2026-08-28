import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/insights_controller.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insights = ref.watch(insightsControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(
              AppLocalizations.of(context)!.insightsTitle,
              style: AppTypography.displayLargeMobile.copyWith(
                fontSize: 24,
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
                _buildWeeklyOverview(context, insights),
                const SizedBox(height: AppSpacing.md),
                _buildCaloriesChart(context, ref, insights),
                if (insights.hasSelectedDay) ...[
                  const SizedBox(height: AppSpacing.sm),
                  _buildSelectedDayCard(context, ref, insights),
                ],
                const SizedBox(height: AppSpacing.md),
                _buildQuickStats(context, insights),
                const SizedBox(height: AppSpacing.md),
                _buildBodyAnalyticsShortcut(context),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyOverview(BuildContext context, InsightsState insights) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildOverviewStat(
            Icons.local_fire_department,
            AppLocalizations.of(context)!.caloriesBurned,
            insights.hasData ? '${insights.weeklyCaloriesBurned}' : '--',
            insights.hasData ? AppLocalizations.of(context)!.kcal : '',
            AppColors.coralAccent,
          ),
          _buildOverviewStat(
            Icons.fitness_center,
            AppLocalizations.of(context)!.workoutsStat,
            insights.hasData ? '${insights.weeklyWorkouts}' : '0',
            AppLocalizations.of(context)!.thisWeek,
            AppColors.primaryFixed,
          ),
          _buildOverviewStat(
            Icons.access_time,
            AppLocalizations.of(context)!.activeTime,
            insights.hasData ? _formatMinutes(insights.weeklyActiveMinutes) : '--',
            insights.hasData ? AppLocalizations.of(context)!.total : '',
            AppColors.cyanAccent,
          ),
        ],
      ),
    );
  }

  String _formatMinutes(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  Widget _buildOverviewStat(
      IconData icon, String label, String value, String unit, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTypography.headlineSmall.copyWith(
            color: color,
            fontSize: 18,
          ),
        ),
        Text(
          unit,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
            fontSize: 10,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildCaloriesChart(
      BuildContext context, WidgetRef ref, InsightsState insights) {
    final l10n = AppLocalizations.of(context)!;
    final dayLabels = [
      l10n.mon, l10n.tue, l10n.wed, l10n.thu, l10n.fri, l10n.sat, l10n.sun,
    ];

    return GestureDetector(
      onTap: () => ref.read(insightsControllerProvider.notifier).clearSelection(),
      child: Container(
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
              l10n.caloriesBurnedTitle,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.onSurfaceVariant,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            if (!insights.hasData)
              _buildEmptyChartPlaceholder(context)
            else
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: _computeMaxY(insights),
                    barTouchData: BarTouchData(
                      enabled: true,
                      handleBuiltInTouches: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          final dayName = dayLabels[group.x.toInt()];
                          final consumed = insights.dailyCaloriesConsumed[group.x.toInt()];
                          final burned = rod.toY.toInt();
                          return BarTooltipItem(
                            '$dayName\n${l10n.burnedLabel}: $burned ${l10n.kcal}\n${l10n.consumedLabel}: $consumed ${l10n.kcal}',
                            AppTypography.labelBold.copyWith(
                              color: AppColors.onSurface,
                              fontSize: 12,
                            ),
                          );
                        },
                      ),
                      touchCallback: (event, response) {
                        if (event is FlLongPressEnd || event is FlPanEndEvent) {
                          return;
                        }
                        if (response?.spot != null) {
                          final index = response!.spot!.touchedBarGroupIndex;
                          ref.read(insightsControllerProvider.notifier).selectDay(index);
                        }
                      },
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final idx = value.toInt();
                            if (idx < 0 || idx >= 7) return const SizedBox();
                            final isSelected = insights.selectedDayIndex == idx;
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                dayLabels[idx],
                                style: AppTypography.labelSmall.copyWith(
                                  color: isSelected
                                      ? AppColors.primaryFixed
                                      : AppColors.onSurfaceVariant,
                                  fontSize: 10,
                                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.normal,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 30,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              '${value.toInt()}',
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.onSurfaceVariant,
                                fontSize: 10,
                              ),
                            );
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: _computeGridInterval(insights),
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: AppColors.surfaceContainerHighest,
                          strokeWidth: 1,
                        );
                      },
                    ),
                    barGroups: List.generate(7, (i) {
                      final isSelected = insights.selectedDayIndex == i;
                      return BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: i < insights.dailyCaloriesBurned.length
                                ? insights.dailyCaloriesBurned[i].toDouble()
                                : 0,
                            color: isSelected
                                ? AppColors.primaryFixed
                                : AppColors.surfaceContainerHighest,
                            width: isSelected ? 28 : 24,
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6)),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  double _computeMaxY(InsightsState insights) {
    final maxBurned = insights.dailyCaloriesBurned.isNotEmpty
        ? insights.dailyCaloriesBurned.reduce((a, b) => a > b ? a : b)
        : 0;
    final maxConsumed = insights.dailyCaloriesConsumed.isNotEmpty
        ? insights.dailyCaloriesConsumed.reduce((a, b) => a > b ? a : b)
        : 0;
    final maxVal = maxBurned > maxConsumed ? maxBurned : maxConsumed;
    if (maxVal <= 0) return 600;
    // Round up to nearest 100, with some headroom
    return (((maxVal + 200) / 100).ceil() * 100).toDouble();
  }

  double _computeGridInterval(InsightsState insights) {
    final maxY = _computeMaxY(insights);
    if (maxY <= 300) return 75;
    if (maxY <= 600) return 150;
    if (maxY <= 1200) return 300;
    return 500;
  }

  Widget _buildSelectedDayCard(
      BuildContext context, WidgetRef ref, InsightsState insights) {
    final l10n = AppLocalizations.of(context)!;
    final data = insights.selectedDayData;
    if (data == null) return const SizedBox();

    final dayLabels = [
      l10n.mon, l10n.tue, l10n.wed, l10n.thu, l10n.fri, l10n.sat, l10n.sun,
    ];
    final dayName = dayLabels[insights.selectedDayIndex];

    return GestureDetector(
      onTap: () {}, // absorb taps so clearSelection from chart doesn't fire
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          border: Border.all(color: AppColors.primaryFixed.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_today, color: AppColors.primaryFixed, size: 16),
                const SizedBox(width: 8),
                Text(
                  dayName,
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.primaryFixed,
                    fontSize: 14,
                    letterSpacing: 1,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => ref.read(insightsControllerProvider.notifier).clearSelection(),
                  child: Icon(Icons.close, color: AppColors.onSurfaceVariant, size: 18),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildDayStat(
                  l10n.consumedLabel,
                  '${data.consumed}',
                  l10n.kcal,
                  AppColors.primaryFixed,
                ),
                const SizedBox(width: 16),
                _buildDayStat(
                  l10n.burnedLabel,
                  '${data.burned}',
                  l10n.kcal,
                  AppColors.coralAccent,
                ),
                const SizedBox(width: 16),
                _buildDayStat(
                  l10n.remainingLabel,
                  '${data.remaining}',
                  l10n.kcal,
                  data.remaining >= 0 ? AppColors.cyanAccent : AppColors.coralAccent,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayStat(String label, String value, String unit, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: AppTypography.headlineSmall.copyWith(
                  color: color,
                  fontSize: 18,
                ),
              ),
              const SizedBox(width: 2),
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  unit,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyChartPlaceholder(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bar_chart,
                color: AppColors.onSurfaceVariant.withValues(alpha: 0.4), size: 48),
            const SizedBox(height: 12),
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
                color: AppColors.onSurfaceVariant.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats(BuildContext context, InsightsState insights) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            Icons.local_fire_department,
            AppLocalizations.of(context)!.caloriesBurned,
            insights.hasData && insights.weeklyCaloriesBurned > 0
                ? '${insights.weeklyCaloriesBurned}'
                : '--',
            insights.hasData && insights.weeklyCaloriesBurned > 0
                ? AppLocalizations.of(context)!.kcalWeek
                : '',
            AppColors.coralAccent,
          ),
        ),
        const SizedBox(width: AppSpacing.gutter),
        Expanded(
          child: _buildStatCard(
            Icons.fitness_center,
            AppLocalizations.of(context)!.workouts,
            insights.hasData && insights.weeklyWorkouts > 0
                ? '${insights.weeklyWorkouts}'
                : '--',
            insights.hasData && insights.weeklyWorkouts > 0
                ? AppLocalizations.of(context)!.perWeek
                : '',
            AppColors.cyanAccent,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
      IconData icon, String label, String value, String unit, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: AppTypography.headlineSmall.copyWith(
                  color: color,
                  fontSize: 24,
                ),
              ),
              if (unit.isNotEmpty) ...[
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    unit,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBodyAnalyticsShortcut(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/body-analytics'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          border: Border.all(color: AppColors.cyanAccent, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.cyanAccent.withValues(alpha: 0.1),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cyanAccent.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.monitor_weight_outlined,
                color: AppColors.cyanAccent,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.bodyAnalytics,
                    style: AppTypography.headlineSmall.copyWith(fontSize: 16),
                  ),
                  Text(
                    AppLocalizations.of(context)!.viewWeightProgress,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
