import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/hydration_controller.dart';

class HydrationQuickButtons extends ConsumerWidget {
  const HydrationQuickButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hydrationState = ref.watch(hydrationControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: _QuickButton(
            label: l10n.plus250ml,
            amount: 0.25,
            isEnabled: !hydrationState.isComplete,
            onTap: () => ref
                .read(hydrationControllerProvider.notifier)
                .addWater(0.25),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _QuickButton(
            label: l10n.plus500ml,
            amount: 0.5,
            isEnabled: !hydrationState.isComplete,
            onTap: () => ref
                .read(hydrationControllerProvider.notifier)
                .addWater(0.5),
          ),
        ),
      ],
    );
  }
}

class _QuickButton extends StatelessWidget {
  final String label;
  final double amount;
  final bool isEnabled;
  final VoidCallback onTap;

  const _QuickButton({
    required this.label,
    required this.amount,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isEnabled
              ? AppColors.cyanAccent.withOpacity(0.1)
              : AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: isEnabled
                ? AppColors.cyanAccent.withOpacity(0.3)
                : AppColors.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add,
              size: 16,
              color: isEnabled
                  ? AppColors.cyanAccent
                  : AppColors.onSurfaceVariant,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppTypography.labelBold.copyWith(
                color: isEnabled
                    ? AppColors.cyanAccent
                    : AppColors.onSurfaceVariant,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
