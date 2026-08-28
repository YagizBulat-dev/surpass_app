import 'dart:math';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/typography.dart';
import '../../../../l10n/app_localizations.dart';

class CalorieRing extends StatelessWidget {
  final double progress;
  final int consumed;
  final int goal;

  const CalorieRing({
    super.key,
    required this.progress,
    required this.consumed,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 80,
      lineWidth: 12,
      percent: min(progress, 1.0),
      animation: true,
      animationDuration: 800,
      circularStrokeCap: CircularStrokeCap.round,
      progressColor: AppColors.primaryFixed,
      backgroundColor: AppColors.surfaceContainerHigh,
      center: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _formatNumber(consumed),
            style: AppTypography.displayLargeMobile.copyWith(
              color: AppColors.onSurface,
              fontSize: 34,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.02,
            ),
          ),
          Text(
            AppLocalizations.of(context)!.calorieRingLabel(goal),
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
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
