import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/utils/body_composition_calculator.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/models/measurement_entry.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/measurement_controller.dart';

class MeasurementScreen extends ConsumerStatefulWidget {
  const MeasurementScreen({super.key});

  @override
  ConsumerState<MeasurementScreen> createState() => _MeasurementScreenState();
}

class _MeasurementScreenState extends ConsumerState<MeasurementScreen> {
  double _neckCm = 38;
  double _waistCm = 80;
  double _hipCm = 95;

  static const double _neckMin = 25;
  static const double _neckMax = 60;
  static const double _waistMin = 50;
  static const double _waistMax = 160;
  static const double _hipMin = 60;
  static const double _hipMax = 170;
  static const double _step = 0.5;

  double? _previewBfPct;
  String? _previewClassification;

  @override
  void initState() {
    super.initState();
    // Initialize from latest measurement if available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final latest = ref.read(measurementControllerProvider).latest;
      if (latest != null) {
        setState(() {
          _neckCm = latest.neckCm;
          _waistCm = latest.waistCm;
          if (latest.hipCm != null) _hipCm = latest.hipCm!;
        });
      }
      _updatePreview();
    });
  }

  void _updatePreview() {
    final user = ref.read(authControllerProvider).valueOrNull;
    if (user == null) return;

    final biometrics = user.biometrics;
    final bfPct = BodyCompositionCalculator.calculateBodyFatPercent(
      gender: biometrics.gender,
      heightCm: biometrics.heightCm,
      neckCm: _neckCm,
      waistCm: _waistCm,
      hipCm: biometrics.gender == Gender.female ? _hipCm : null,
    );

    if (bfPct == null) {
      setState(() {
        _previewBfPct = null;
        _previewClassification = null;
      });
      return;
    }

    final classification = BodyCompositionCalculator.classifyBodyFat(
      bfPct,
      biometrics.gender,
      biometrics.age,
    );

    setState(() {
      _previewBfPct = bfPct;
      _previewClassification = classification;
    });
  }

  Future<void> _save() async {
    final user = ref.read(authControllerProvider).valueOrNull;
    if (user == null) return;

    if (user.biometrics.gender == Gender.female) {
      // Hip required for females
    }

    await ref.read(measurementControllerProvider.notifier).saveMeasurement(
          neckCm: _neckCm,
          waistCm: _waistCm,
          hipCm: user.biometrics.gender == Gender.female ? _hipCm : null,
        );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.measurementSaved),
          backgroundColor: AppColors.primaryFixed,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authControllerProvider).valueOrNull;
    final isFemale = user?.biometrics.gender == Gender.female;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: Text(
              l10n.bodyMeasurement,
              style: AppTypography.headlineSmall.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
            actions: [
              TextButton(
                onPressed: _save,
                child: Text(
                  l10n.saveChanges,
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.primaryFixed,
                  ),
                ),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.sm),
                _buildInfoCard(l10n),
                const SizedBox(height: AppSpacing.md),
                _buildSlider(
                  label: l10n.neckCm,
                  value: _neckCm,
                  min: _neckMin,
                  max: _neckMax,
                  onChanged: (v) {
                    setState(() => _neckCm = v);
                    _updatePreview();
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                _buildSlider(
                  label: l10n.waistCm,
                  value: _waistCm,
                  min: _waistMin,
                  max: _waistMax,
                  onChanged: (v) {
                    setState(() => _waistCm = v);
                    _updatePreview();
                  },
                ),
                if (isFemale) ...[
                  const SizedBox(height: AppSpacing.md),
                  _buildSlider(
                    label: l10n.hipCm,
                    value: _hipCm,
                    min: _hipMin,
                    max: _hipMax,
                    onChanged: (v) {
                      setState(() => _hipCm = v);
                      _updatePreview();
                    },
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                if (_previewBfPct != null) _buildPreviewCard(l10n),
                const SizedBox(height: AppSpacing.md),
                _buildHistorySection(l10n),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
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
              Icons.info_outline,
              color: AppColors.primaryFixed,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              l10n.measurementInfo,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlider({
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          // Label
          Text(
            label,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          // Large value display
          Text(
            '${value.toStringAsFixed(1)} cm',
            style: AppTypography.displayLargeMobile.copyWith(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          // Slider with +/- buttons
          Row(
            children: [
              // Minus button
              _buildStepperButton(
                icon: Icons.remove,
                onTap: () {
                  final newVal = (value - _step).clamp(min, max);
                  onChanged(newVal);
                },
              ),
              // Slider
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: AppColors.primaryFixed,
                    inactiveTrackColor: AppColors.surfaceContainerHighest,
                    thumbColor: AppColors.primaryFixed,
                    overlayColor: AppColors.primaryFixed.withOpacity(0.2),
                    trackHeight: 6,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
                  ),
                  child: Slider(
                    value: value,
                    min: min,
                    max: max,
                    divisions: ((max - min) / _step).round(),
                    onChanged: onChanged,
                  ),
                ),
              ),
              // Plus button
              _buildStepperButton(
                icon: Icons.add,
                onTap: () {
                  final newVal = (value + _step).clamp(min, max);
                  onChanged(newVal);
                },
              ),
            ],
          ),
          // Min/Max labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${min.round()}',
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.onSurfaceVariant.withOpacity(0.5),
                ),
              ),
              Text(
                '${max.round()}',
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.onSurfaceVariant.withOpacity(0.5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepperButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.primaryFixed.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.primaryFixed.withOpacity(0.3),
          ),
        ),
        child: Icon(
          icon,
          color: AppColors.primaryFixed,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildPreviewCard(AppLocalizations l10n) {
    final user = ref.read(authControllerProvider).valueOrNull;
    final bfPct = _previewBfPct!;
    final leanMass = BodyCompositionCalculator.calculateLeanMassKg(
      user?.biometrics.weightKg ?? 0,
      bfPct,
    );
    final fatMass = BodyCompositionCalculator.calculateFatMassKg(
      user?.biometrics.weightKg ?? 0,
      bfPct,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.primaryFixed.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryFixed.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            l10n.bodyFatPercent,
            style: AppTypography.labelBold.copyWith(
              color: AppColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: (bfPct / 50).clamp(0, 1),
                  strokeWidth: 8,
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
                        style: AppTypography.displayLargeMobile.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: _getBfColor(bfPct),
                        ),
                      ),
                      Text(
                        '%',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: _getBfColor(bfPct).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _previewClassification ?? '',
              style: AppTypography.labelBold.copyWith(
                color: _getBfColor(bfPct),
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildMassItem(
                  l10n.leanMass,
                  '${leanMass.toStringAsFixed(1)} kg',
                  AppColors.primaryFixed,
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColors.surfaceContainerHighest,
              ),
              Expanded(
                child: _buildMassItem(
                  l10n.fatMass,
                  '${fatMass.toStringAsFixed(1)} kg',
                  AppColors.error,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMassItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.headlineSmall.copyWith(
            color: color,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildHistorySection(AppLocalizations l10n) {
    final history = ref.watch(measurementControllerProvider).history;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.measurementHistory,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        if (history.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              border: Border.all(color: AppColors.surfaceContainerHighest),
            ),
            child: Center(
              child: Text(
                l10n.noMeasurements,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant.withOpacity(0.5),
                ),
              ),
            ),
          )
        else
          ...history.take(10).map((entry) => _buildHistoryItem(entry, l10n)),
      ],
    );
  }

  Widget _buildHistoryItem(MeasurementEntry entry, AppLocalizations l10n) {
    final date = entry.recordedAt;
    final dateStr = '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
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
              color: _getBfColor(entry.bodyFatPct).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                entry.bodyFatPct.toStringAsFixed(1),
                style: AppTypography.labelBold.copyWith(
                  color: _getBfColor(entry.bodyFatPct),
                  fontSize: 13,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateStr,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${l10n.neckCm}: ${entry.neckCm.toStringAsFixed(1)} · ${l10n.waistCm}: ${entry.waistCm.toStringAsFixed(1)}${entry.hipCm != null ? ' · ${l10n.hipCm}: ${entry.hipCm!.toStringAsFixed(1)}' : ''}',
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _confirmDelete(entry.id),
            icon: Icon(
              Icons.delete_outline,
              color: AppColors.onSurfaceVariant.withOpacity(0.5),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(String id) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text(l10n.deleteMeasurement),
        content: Text(l10n.deleteMeasurementConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              ref.read(measurementControllerProvider.notifier).deleteMeasurement(id);
              Navigator.of(ctx).pop();
            },
            child: Text(
              l10n.delete,
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  Color _getBfColor(double bfPct) {
    if (bfPct < 10) return const Color(0xFF4CAF50);
    if (bfPct < 20) return const Color(0xFF8BC34A);
    if (bfPct < 25) return const Color(0xFFFFC107);
    if (bfPct < 30) return const Color(0xFFFF9800);
    return const Color(0xFFF44336);
  }
}
