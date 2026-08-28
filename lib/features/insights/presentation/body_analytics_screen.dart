import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../profile/controllers/measurement_controller.dart';

class BodyAnalyticsScreen extends ConsumerWidget {
  const BodyAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final measurements = ref.watch(measurementControllerProvider);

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
              AppLocalizations.of(context)!.bodyAnalytics,
              style: AppTypography.headlineMedium.copyWith(
                color: AppColors.primaryFixedDim,
                fontSize: 20,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.add, color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          SliverPadding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.sm),
                _buildWeightProgress(context, measurements),
                const SizedBox(height: AppSpacing.md),
                _buildBiometricGrid(context, measurements),
                const SizedBox(height: AppSpacing.md),
                _buildVisualProgress(context, measurements),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeightProgress(
      BuildContext context, MeasurementState measurements) {
    final history = measurements.history;
    final hasWeightData = history.isNotEmpty;
    final currentWeight =
        hasWeightData ? history.last.weightKgSnapshot : 0.0;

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.currentWeight,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        hasWeightData
                            ? currentWeight.toStringAsFixed(1)
                            : '--',
                        style: AppTypography.displayLargeMobile.copyWith(
                          fontSize: 40,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (hasWeightData) ...[
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            AppLocalizations.of(context)!.kg,
                            style: AppTypography.bodyLarge.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              if (hasWeightData && history.length >= 2)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        history.last.weightKgSnapshot <
                                history.first.weightKgSnapshot
                            ? Icons.trending_down
                            : Icons.trending_up,
                        color: AppColors.primaryFixed,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${(history.last.weightKgSnapshot - history.first.weightKgSnapshot).toStringAsFixed(1)}${AppLocalizations.of(context)!.kg} ${AppLocalizations.of(context)!.total}',
                        style: AppTypography.labelBold.copyWith(
                          color: AppColors.primaryFixed,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (!hasWeightData)
            _buildEmptyChartPlaceholder(
                AppLocalizations.of(context)!.noWeightData)
          else
            SizedBox(
              height: 120,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final months = [
                            AppLocalizations.of(context)!.jan,
                            AppLocalizations.of(context)!.feb,
                            AppLocalizations.of(context)!.mar,
                            AppLocalizations.of(context)!.apr,
                            AppLocalizations.of(context)!.may,
                            AppLocalizations.of(context)!.jun,
                          ];
                          if (value.toInt() < months.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                months[value.toInt()],
                                style: AppTypography.labelSmall.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                  fontSize: 10,
                                ),
                              ),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: history
                          .asMap()
                          .entries
                          .map((entry) => FlSpot(
                              entry.key.toDouble(),
                              entry.value.weightKgSnapshot))
                          .toList(),
                      isCurved: true,
                      color: AppColors.primaryFixed,
                      barWidth: 3,
                      dotData: FlDotData(
                        getDotPainter: (spot, percent, bar, index) {
                          return FlDotCirclePainter(
                            radius: 4,
                            color: AppColors.primaryFixed,
                            strokeWidth: 2,
                            strokeColor: AppColors.surface,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.primaryFixed.withValues(alpha: 0.3),
                            AppColors.primaryFixed.withValues(alpha: 0.0),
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
    );
  }

  Widget _buildBiometricGrid(BuildContext context, MeasurementState measurements) {
    final latest = measurements.latest;
    final hasData = latest != null;

    final metrics = [
      (Icons.monitor_weight, AppLocalizations.of(context)!.bodyFat,
          hasData ? '${latest.bodyFatPct.toStringAsFixed(1)}%' : '--',
          '', AppColors.primaryFixed),
      (Icons.fitness_center, AppLocalizations.of(context)!.muscleMass,
          hasData ? '${latest.leanMassKg.toStringAsFixed(1)} ${AppLocalizations.of(context)!.kg}' : '--',
          '', AppColors.cyanAccent),
      (Icons.straighten, AppLocalizations.of(context)!.chest,
          hasData ? '-- cm' : '--',
          '', AppColors.primaryFixedDim),
      (Icons.accessibility_new, AppLocalizations.of(context)!.waist,
          hasData ? '${latest.waistCm.toStringAsFixed(1)} cm' : '--',
          '', AppColors.coralAccent),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSpacing.gutter,
      crossAxisSpacing: AppSpacing.gutter,
      childAspectRatio: 1.4,
      children: metrics.map((metric) {
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(metric.$1, color: AppColors.onSurfaceVariant, size: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    metric.$2,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        metric.$3,
                        style: AppTypography.headlineSmall.copyWith(
                          fontSize: 18,
                        ),
                      ),
                      if (metric.$4.isNotEmpty) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: metric.$5.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            metric.$4,
                            style: AppTypography.labelSmall.copyWith(
                              color: metric.$5,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVisualProgress(
      BuildContext context, MeasurementState measurements) {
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
            AppLocalizations.of(context)!.visualProgress,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                      ),
                      child: const Center(
                        child: Icon(Icons.person,
                            color: AppColors.onSurfaceVariant, size: 48),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context)!.day1,
                      style: AppTypography.labelBold.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.gutter),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                      ),
                      child: const Center(
                        child: Icon(Icons.person,
                            color: AppColors.onSurfaceVariant, size: 48),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context)!.day30,
                      style: AppTypography.labelBold.copyWith(
                        color: AppColors.primaryFixed,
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

  Widget _buildEmptyChartPlaceholder(String message) {
    return SizedBox(
      height: 120,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.show_chart,
                color: AppColors.onSurfaceVariant.withValues(alpha: 0.4),
                size: 36),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
