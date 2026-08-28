import 'dart:math';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';

class HydrationRing extends StatelessWidget {
  final double progress;
  final double consumedLiters;
  final double goalLiters;

  const HydrationRing({
    super.key,
    required this.progress,
    required this.consumedLiters,
    required this.goalLiters,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 52,
      lineWidth: 10,
      percent: min(progress, 1.0),
      animation: true,
      animationDuration: 800,
      circularStrokeCap: CircularStrokeCap.round,
      progressColor: AppColors.cyanAccent,
      backgroundColor: AppColors.surfaceContainerHigh,
      center: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.water_drop,
            color: AppColors.cyanAccent,
            size: 20,
          ),
          const SizedBox(height: 2),
          Text(
            '${consumedLiters.toStringAsFixed(1)}L',
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.onSurface,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            '/ ${goalLiters.toStringAsFixed(1)}L',
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
