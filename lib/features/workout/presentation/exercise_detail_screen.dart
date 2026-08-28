import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../shared/models/workout_model.dart';
import '../../../l10n/app_localizations.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final String exerciseId;
  final ExerciseModel? exercise;

  const ExerciseDetailScreen({
    super.key,
    required this.exerciseId,
    this.exercise,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final ex = exercise;

    if (ex == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Text(l10n.noDescription),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              left: AppSpacing.marginMobile,
              right: AppSpacing.marginMobile,
              bottom: 12,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border(bottom: BorderSide(color: AppColors.outlineVariant)),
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
                  child: Text(
                    ex.name,
                    style: AppTypography.headlineSmall.copyWith(
                      fontStyle: FontStyle.italic,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.md),
                  _buildMuscleTags(ex),
                  const SizedBox(height: AppSpacing.sm),
                  _buildDescription(context, ex),
                  const SizedBox(height: AppSpacing.md),
                  _buildSetTable(context, ex),
                  const SizedBox(height: AppSpacing.md),
                  _buildExerciseTips(context, ex),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMuscleTags(ExerciseModel exercise) {
    return Wrap(
      spacing: 8,
      children: exercise.muscleGroups.map((group) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryFixed.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primaryFixed.withOpacity(0.3)),
          ),
          child: Text(
            group,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.primaryFixed,
              fontSize: 12,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDescription(BuildContext context, ExerciseModel exercise) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Text(
        exercise.description.isNotEmpty
            ? exercise.description
            : AppLocalizations.of(context)!.noDescription,
        style: AppTypography.bodyMedium.copyWith(
          color: AppColors.onSurface,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildSetTable(BuildContext context, ExerciseModel exercise) {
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
          Text(
            AppLocalizations.of(context)!.setsTitle,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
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
          ...exercise.sets.map((set) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${set.setNumber}',
                      style: AppTypography.bodyMedium.copyWith(
                        color: set.isCompleted
                            ? AppColors.primaryFixed
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '${set.weightKg.toInt()} kg',
                      style: AppTypography.bodyMedium.copyWith(
                        color: set.isCompleted
                            ? AppColors.primaryFixed
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '${set.targetReps}',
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

  Widget _buildExerciseTips(BuildContext context, ExerciseModel exercise) {
    final l10n = AppLocalizations.of(context)!;
    final tips = exercise.name.toLowerCase().contains('dip')
        ? l10n.dipsTips
        : l10n.genericExerciseTips;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border(left: BorderSide(color: AppColors.cyanAccent, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.psychology, color: AppColors.cyanAccent, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.aiFormTips,
                style: AppTypography.labelBold.copyWith(
                  color: AppColors.cyanAccent,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            tips,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.onSurface,
              height: 1.6,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
