import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/typography.dart';
import '../../../../l10n/app_localizations.dart';

class StreakBadge extends StatelessWidget {
  final int days;

  const StreakBadge({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryFixed.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryFixed.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.local_fire_department,
            color: AppColors.primaryFixed,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            AppLocalizations.of(context)!.dayStreak(days),
            style: AppTypography.labelBold.copyWith(
              color: AppColors.primaryFixed,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
