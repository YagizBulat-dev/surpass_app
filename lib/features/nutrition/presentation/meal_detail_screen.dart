import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/meal_model.dart';
import '../../../shared/models/macro_model.dart';
import '../../../shared/widgets/primary_button.dart';
import '../controllers/nutrition_controller.dart';

class MealDetailScreen extends ConsumerWidget {
  const MealDetailScreen({super.key, this.meal});

  final MealModel? meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mealToShow = meal ??
        MealModel(
          id: 'scan_1',
          name: AppLocalizations.of(context)!.grilledChickenRice,
          type: MealType.lunch,
          calories: 580,
          macros: const MacroModel(protein: 48, carbs: 52, fat: 16),
          loggedAt: DateTime(2026, 7, 24, 12, 30),
          ingredients: [
            IngredientModel(
              name: AppLocalizations.of(context)!.grilledChickenBreast,
              quantity: 200,
              unit: AppLocalizations.of(context)!.g,
              macros: const MacroModel(protein: 42, carbs: 0, fat: 8),
            ),
            IngredientModel(
              name: AppLocalizations.of(context)!.brownRice,
              quantity: 150,
              unit: AppLocalizations.of(context)!.g,
              macros: const MacroModel(protein: 4, carbs: 48, fat: 2),
            ),
            IngredientModel(
              name: AppLocalizations.of(context)!.mixedVegetables,
              quantity: 100,
              unit: AppLocalizations.of(context)!.g,
              macros: const MacroModel(protein: 2, carbs: 8, fat: 1),
            ),
            IngredientModel(
              name: AppLocalizations.of(context)!.oliveOil,
              quantity: 10,
              unit: 'ml',
              macros: const MacroModel(protein: 0, carbs: 0, fat: 10),
            ),
          ],
        );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.surfaceContainerHigh,
                child: const Center(
                  child: Icon(
                    Icons.restaurant,
                    color: AppColors.onSurfaceVariant,
                    size: 64,
                  ),
                ),
              ),
            ),
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurface),
            ),
          ),
          SliverPadding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.md),
                _buildMealHeader(context, mealToShow),
                const SizedBox(height: AppSpacing.md),
                _buildMacroBreakdown(context, mealToShow),
                const SizedBox(height: AppSpacing.md),
                _buildIngredientList(context, mealToShow),
                const SizedBox(height: AppSpacing.md),
                PrimaryButton(
                  label: AppLocalizations.of(context)!.logMealJournal,
                  onPressed: () async {
                    final controller = ref.read(nutritionControllerProvider.notifier);
                    controller.logMeal(mealToShow);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(AppLocalizations.of(context)!.mealLogged),
                          backgroundColor: AppColors.primaryFixed,
                        ),
                      );
                      context.pop();
                    }
                  },
                ),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealHeader(BuildContext context, MealModel meal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          meal.name,
          style: AppTypography.displayLargeMobile.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildStatChip(Icons.local_fire_department, '${meal.calories} ${AppLocalizations.of(context)!.kcal}',
                AppColors.coralAccent),
            const SizedBox(width: 12),
            _buildStatChip(Icons.access_time,
                _formatTime(meal.loggedAt),
                AppColors.onSurfaceVariant),
          ],
        ),
      ],
    );
  }

  Widget _buildStatChip(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(
          text,
          style: AppTypography.labelSmall.copyWith(color: color),
        ),
      ],
    );
  }

  Widget _buildMacroBreakdown(BuildContext context, MealModel meal) {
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
          _buildMacroItem(AppLocalizations.of(context)!.calories, '${meal.calories}', AppLocalizations.of(context)!.kcal,
              AppColors.coralAccent),
          _buildMacroItem(
              AppLocalizations.of(context)!.protein, '${meal.macros.protein.toInt()}', AppLocalizations.of(context)!.g,
              AppColors.primaryFixed),
          _buildMacroItem(
              AppLocalizations.of(context)!.carbs, '${meal.macros.carbs.toInt()}', AppLocalizations.of(context)!.g,
              AppColors.cyanAccent),
          _buildMacroItem(
              AppLocalizations.of(context)!.fat, '${meal.macros.fat.toInt()}', AppLocalizations.of(context)!.g,
              AppColors.primaryFixedDim),
        ],
      ),
    );
  }

  Widget _buildMacroItem(
      String label, String value, String unit, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.headlineSmall.copyWith(
            color: color,
            fontSize: 22,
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
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildIngredientList(BuildContext context, MealModel meal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.ingredients,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        ...meal.ingredients.map((ingredient) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(color: AppColors.surfaceContainerHighest),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ingredient.name,
                          style: AppTypography.headlineSmall.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          '${ingredient.quantity.toInt()} ${ingredient.unit}',
                          style: AppTypography.labelSmall.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${ingredient.macros.calories.toInt()} ${AppLocalizations.of(context)!.kcal}',
                    style: AppTypography.labelBold.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : hour;
    return '$displayHour:$minute $period';
  }
}
