import 'dart:math';
import '../../shared/models/user_model.dart';

/// US Navy body composition calculator.
///
/// Uses the DoD Instruction 1308.31 formula to estimate body fat percentage
/// from four circumference measurements (neck, waist, hip) plus height.
class BodyCompositionCalculator {
  BodyCompositionCalculator._();

  // ── US Navy Body Fat Formula ──────────────────────────────────────────────

  /// Calculates body fat percentage using the US Navy method.
  ///
  /// [gender] — biological sex (male/female affects formula)
  /// [heightCm] — total height in centimetres
  /// [neckCm] — neck circumference at narrowest point
  /// [waistCm] — waist circumference at navel level
  /// [hipCm] — hip circumference at widest point (required for females)
  ///
  /// Returns a percentage (e.g. 15.2) or `null` if inputs are invalid.
  static double? calculateBodyFatPercent({
    required Gender gender,
    required double heightCm,
    required double neckCm,
    required double waistCm,
    double? hipCm,
  }) {
    // Convert cm → inches (US Navy formula is imperial)
    final double heightIn = heightCm / 2.54;
    final double neckIn = neckCm / 2.54;
    final double waistIn = waistCm / 2.54;

    switch (gender) {
      case Gender.male:
        // 86.010 × log10(waist − neck) − 70.041 × log10(height) + 36.76
        final waistMinusNeck = waistIn - neckIn;
        if (waistMinusNeck <= 0 || heightIn <= 0) return null;
        final bfPct = 86.010 * _log10(waistMinusNeck) -
            70.041 * _log10(heightIn) +
            36.76;
        return _clamp(bfPct);

      case Gender.female:
        // 163.205 × log10(waist + hip − neck) − 97.684 × log10(height) − 78.387
        if (hipCm == null) return null;
        final hipIn = hipCm / 2.54;
        final waistHipNeck = waistIn + hipIn - neckIn;
        if (waistHipNeck <= 0 || heightIn <= 0) return null;
        final bfPct = 163.205 * _log10(waistHipNeck) -
            97.684 * _log10(heightIn) -
            78.387;
        return _clamp(bfPct);

      case Gender.other:
        // Average of male and female formulas
        final bfMale = calculateBodyFatPercent(
          gender: Gender.male,
          heightCm: heightCm,
          neckCm: neckCm,
          waistCm: waistCm,
        );
        final bfFemale = calculateBodyFatPercent(
          gender: Gender.female,
          heightCm: heightCm,
          neckCm: neckCm,
          waistCm: waistCm,
          hipCm: hipCm,
        );
        if (bfMale == null && bfFemale == null) return null;
        if (bfMale == null) return bfFemale;
        if (bfFemale == null) return bfMale;
        return (bfMale + bfFemale) / 2;
    }
  }

  // ── Classification ────────────────────────────────────────────────────────

  /// Returns a human-readable body fat classification string.
  ///
  /// Ranges based on ACE (American Council on Exercise) guidelines.
  static String classifyBodyFat(double bfPct, Gender gender, int age) {
    switch (gender) {
      case Gender.male:
        if (age < 40) {
          if (bfPct < 6) return 'Essential Fat';
          if (bfPct < 14) return 'Athletic';
          if (bfPct < 18) return 'Fitness';
          if (bfPct < 25) return 'Average';
          return 'Above Average';
        } else {
          if (bfPct < 8) return 'Essential Fat';
          if (bfPct < 16) return 'Athletic';
          if (bfPct < 20) return 'Fitness';
          if (bfPct < 27) return 'Average';
          return 'Above Average';
        }

      case Gender.female:
        if (age < 40) {
          if (bfPct < 14) return 'Essential Fat';
          if (bfPct < 21) return 'Athletic';
          if (bfPct < 25) return 'Fitness';
          if (bfPct < 32) return 'Average';
          return 'Above Average';
        } else {
          if (bfPct < 16) return 'Essential Fat';
          if (bfPct < 23) return 'Athletic';
          if (bfPct < 27) return 'Fitness';
          if (bfPct < 34) return 'Average';
          return 'Above Average';
        }

      case Gender.other:
        // Use midpoint of male/female ranges
        if (bfPct < 10) return 'Essential Fat';
        if (bfPct < 17.5) return 'Athletic';
        if (bfPct < 21.5) return 'Fitness';
        if (bfPct < 28.5) return 'Average';
        return 'Above Average';
    }
  }

  // ── Lean / Fat Mass ───────────────────────────────────────────────────────

  /// Calculates lean body mass in kilograms.
  static double calculateLeanMassKg(double weightKg, double bfPct) {
    return weightKg * (1 - bfPct / 100);
  }

  /// Calculates fat mass in kilograms.
  static double calculateFatMassKg(double weightKg, double bfPct) {
    return weightKg * (bfPct / 100);
  }

  // ── TDEE Estimation ──────────────────────────────────────────────────────

  /// Estimates Total Daily Energy Expenditure using the Mifflin-St Jeor
  /// equation with an activity multiplier.
  ///
  /// [weightKg], [heightCm], [age] — basic biometrics
  /// [gender] — biological sex
  /// [activityLevel] — 1.2 (sedentary) to 1.9 (very active)
  static double calculateTDEE({
    required Gender gender,
    required double weightKg,
    required double heightCm,
    required int age,
    double activityLevel = 1.55,
  }) {
    double bmr;
    switch (gender) {
      case Gender.male:
        bmr = 10 * weightKg + 6.25 * heightCm - 5 * age + 5;
        break;
      case Gender.female:
        bmr = 10 * weightKg + 6.25 * heightCm - 5 * age - 161;
        break;
      case Gender.other:
        // Average of male and female BMR
        final bmrMale = 10 * weightKg + 6.25 * heightCm - 5 * age + 5;
        final bmrFemale = 10 * weightKg + 6.25 * heightCm - 5 * age - 161;
        bmr = (bmrMale + bmrFemale) / 2;
        break;
    }
    return bmr * activityLevel;
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  static double _log10(double x) => log(x) / ln10;

  static double _clamp(double value) {
    if (value.isNaN || value.isInfinite) return 0;
    return value.clamp(2.0, 60.0);
  }
}
