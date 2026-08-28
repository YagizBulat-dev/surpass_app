import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/nutrition_controller.dart';
import '../../hydration/controllers/hydration_controller.dart';

class NutritionScreen extends ConsumerWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nutrition = ref.watch(nutritionControllerProvider);
    final remainingCalories = ref.read(nutritionControllerProvider.notifier).remainingCalories;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(
              AppLocalizations.of(context)!.surpassLabel,
              style: AppTypography.headlineSmall.copyWith(
                color: AppColors.primaryFixed,
                fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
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
                _buildDateSelector(context, ref, nutrition.selectedDate),
                const SizedBox(height: AppSpacing.md),
                _buildMacroOverview(context, nutrition, remainingCalories),
                const SizedBox(height: AppSpacing.md),
                _buildMacroBars(context, nutrition),
                const SizedBox(height: AppSpacing.md),
                _buildMealsSection(context, ref, nutrition),
                const SizedBox(height: AppSpacing.md),
                _buildWaterWidget(context, ref, nutrition),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector(BuildContext context, WidgetRef ref, DateTime selectedDate) {
    final now = DateTime.now();
    final days = List.generate(7, (i) => now.subtract(Duration(days: 6 - i)));

    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        itemBuilder: (context, index) {
          final day = days[index];
          final isSelected = DateUtils.isSameDay(day, selectedDate);
          final isToday = DateUtils.isSameDay(day, now);

          return GestureDetector(
            onTap: () =>
                ref.read(nutritionControllerProvider.notifier).selectDate(day),
            child: Container(
              width: 56,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryFixed
                      : AppColors.surfaceContainerHighest,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('EEE').format(day),
                    style: AppTypography.labelSmall.copyWith(
                      color: isSelected
                          ? AppColors.primaryFixed
                          : AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('d').format(day),
                    style: AppTypography.headlineSmall.copyWith(
                      color: isSelected
                          ? AppColors.primaryFixed
                          : AppColors.onSurface,
                      fontSize: 18,
                    ),
                  ),
                  if (isToday) ...[
                    const SizedBox(height: 2),
                    Text(
                      AppLocalizations.of(context)!.today,
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.primaryFixed,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMacroOverview(BuildContext context, NutritionState nutrition, int remainingCalories) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 160,
            width: 160,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 160,
                  width: 160,
                  child: CircularProgressIndicator(
                    value: nutrition.calorieProgress.clamp(0.0, 1.0),
                    strokeWidth: 12,
                    backgroundColor: AppColors.surfaceContainerHighest,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primaryFixed),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${_formatNumber(remainingCalories)}',
                      style: AppTypography.displayLargeMobile.copyWith(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context)!.kcalRemaining,
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroBars(BuildContext context, NutritionState nutrition) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          _buildMacroRow(
            AppLocalizations.of(context)!.protein,
            nutrition.proteinConsumed,
            nutrition.macroGoals.protein,
            AppLocalizations.of(context)!.g,
            AppColors.primaryFixed,
          ),
          const SizedBox(height: 12),
          _buildMacroRow(
            AppLocalizations.of(context)!.carbs,
            nutrition.carbsConsumed,
            nutrition.macroGoals.carbs,
            AppLocalizations.of(context)!.g,
            AppColors.cyanAccent,
          ),
          const SizedBox(height: 12),
          _buildMacroRow(
            AppLocalizations.of(context)!.fats,
            nutrition.fatConsumed,
            nutrition.macroGoals.fat,
            AppLocalizations.of(context)!.g,
            AppColors.primaryFixedDim,
          ),
        ],
      ),
    );
  }

  Widget _buildMacroRow(
      String label, double current, double goal, String unit, Color color) {
    final progress = goal > 0 ? (current / goal).clamp(0.0, 1.0) : 0.0;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: AppTypography.labelSmall
                    .copyWith(color: AppColors.onSurface)),
            Text('${current.toInt()}${unit} / ${goal.toInt()}${unit}',
                style: AppTypography.labelSmall
                    .copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 6,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(3),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMealsSection(
      BuildContext context, WidgetRef ref, NutritionState nutrition) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.meals,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        ...nutrition.meals.map((meal) => _buildMealCard(context, meal)),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => context.push('/nutrition/scan'),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(
                color: AppColors.outlineVariant,
                width: 1,
                style: BorderStyle.solid,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.primaryFixed,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.scanMealAI,
                        style: AppTypography.headlineSmall.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.scanMealDesc,
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right,
                    color: AppColors.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMealCard(BuildContext context, dynamic meal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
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
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: const Icon(Icons.restaurant,
                color: AppColors.onSurfaceVariant, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: AppTypography.headlineSmall.copyWith(fontSize: 14),
                ),
                Text(
                  '${meal.calories} ${AppLocalizations.of(context)!.kcal}',
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: AppColors.primaryFixed, size: 20),
        ],
      ),
    );
  }

  Widget _buildWaterWidget(BuildContext context, WidgetRef ref, NutritionState nutrition) {
    final progress = nutrition.waterGoalLiters > 0
        ? (nutrition.waterLiters / nutrition.waterGoalLiters).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.water_drop,
                  color: AppColors.cyanAccent, size: 20),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.waterIntake,
                style: AppTypography.headlineSmall.copyWith(fontSize: 14),
              ),
              const Spacer(),
              Text(
                '${nutrition.waterLiters.toStringAsFixed(1)}L / ${nutrition.waterGoalLiters}L',
                style: AppTypography.labelSmall
                    .copyWith(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cyanAccent,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => ref
                      .read(hydrationControllerProvider.notifier)
                      .addWater(0.25),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context)!.plus250ml,
                        style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurface,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  onTap: () => ref
                      .read(hydrationControllerProvider.notifier)
                      .addWater(0.5),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context)!.plus500ml,
                        style: AppTypography.labelBold.copyWith(
                          color: AppColors.onSurface,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNumber(int value) {
    return value.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}
