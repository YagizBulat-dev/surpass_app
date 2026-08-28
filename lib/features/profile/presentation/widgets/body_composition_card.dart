import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/typography.dart';
import '../../../../core/constants/spacing.dart';
import '../../../../core/utils/body_composition_calculator.dart';
import '../../../../features/auth/controllers/auth_controller.dart';
import '../../../../shared/models/user_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/measurement_controller.dart';

/// Card displayed on the profile screen showing body composition data.
///
/// Shows the latest US Navy measurement result with a circular gauge,
/// classification label, trend indicator, and lean/fat mass values.
class BodyCompositionCard extends ConsumerWidget {
  const BodyCompositionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final measurementState = ref.watch(measurementControllerProvider);
    final latest = measurementState.latest;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.bodyComposition,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.onSurfaceVariant,
                letterSpacing: 1.5,
              ),
            ),
            GestureDetector(
              onTap: () => context.push('/measurement'),
              child: Text(
                latest != null ? l10n.measure : l10n.measure,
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
          child: latest != null
              ? _buildContent(context, latest, l10n, ref)
              : _buildEmptyState(context, l10n),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    return GestureDetector(
      onTap: () => context.push('/measurement'),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.accessibility_new,
                  color: AppColors.primaryFixed,
                  size: 32,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.noMeasurements,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.tapToMeasure,
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.primaryFixed,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    dynamic latest,
    AppLocalizations l10n,
    WidgetRef ref,
  ) {
    final bfPct = latest.bodyFatPct as double;
    final user = ref.read(authControllerProvider).valueOrNull;
    final gender = user?.biometrics.gender ?? Gender.other;
    final age = user?.biometrics.age ?? 25;

    final classification = BodyCompositionCalculator.classifyBodyFat(
      bfPct,
      gender,
      age,
    );

    // Calculate trend (compare with second latest)
    final history = ref.read(measurementControllerProvider).history;
    double? trend;
    if (history.length >= 2) {
      trend = latest.bodyFatPct - history[1].bodyFatPct;
    }

    return Row(
      children: [
        // Circular gauge
        SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: (bfPct / 50).clamp(0.0, 1.0),
                strokeWidth: 6,
                backgroundColor: AppColors.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation<Color>(
                  _getBfColor(bfPct),
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      bfPct.toStringAsFixed(1),
                      style: AppTypography.headlineSmall.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: _getBfColor(bfPct),
                      ),
                    ),
                    Text(
                      '%',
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
        ),
        const SizedBox(width: 16),
        // Details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    classification,
                    style: AppTypography.bodyMedium.copyWith(
                      color: _getBfColor(bfPct),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (trend != null) ...[
                    const SizedBox(width: 8),
                    Icon(
                      trend < 0 ? Icons.trending_down : Icons.trending_up,
                      color: trend < 0
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFF44336),
                      size: 16,
                    ),
                    Text(
                      '${trend > 0 ? '+' : ''}${trend.toStringAsFixed(1)}%',
                      style: AppTypography.labelSmall.copyWith(
                        color: trend < 0
                            ? const Color(0xFF4CAF50)
                            : const Color(0xFFF44336),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildMiniStat(
                    l10n.leanMass,
                    '${latest.leanMassKg.toStringAsFixed(1)} kg',
                  ),
                  const SizedBox(width: 16),
                  _buildMiniStat(
                    l10n.fatMass,
                    '${latest.fatMassKg.toStringAsFixed(1)} kg',
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(latest.recordedAt),
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.onSurfaceVariant.withOpacity(0.5),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMiniStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  Color _getBfColor(double bfPct) {
    if (bfPct < 10) return const Color(0xFF4CAF50);
    if (bfPct < 20) return const Color(0xFF8BC34A);
    if (bfPct < 25) return const Color(0xFFFFC107);
    if (bfPct < 30) return const Color(0xFFFF9800);
    return const Color(0xFFF44336);
  }
}
