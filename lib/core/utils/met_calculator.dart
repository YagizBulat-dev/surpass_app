import '../../shared/models/user_model.dart';
import '../../shared/models/workout_model.dart';

/// Hybrid calorie burn calculator.
///
/// Base formula: Calories = MET × weightKg × durationHours × intensityMultiplier
///
/// MET values are sourced from the ACSM Compendium of Physical Activities.
/// An optional AI enrichment layer can refine the estimate by ±20 % (Phase 3).
class MetCalculator {
  MetCalculator._();

  // ── MET values by training focus (ACSM standards) ──────────────────────
  static const Map<TrainingFocus, double> _baseMet = {
    TrainingFocus.calisthenics: 5.0,  // moderate bodyweight resistance
    TrainingFocus.bodybuilding: 6.0,  // free-weight / machine resistance
    TrainingFocus.hybrid: 5.5,        // mixed
  };

  // ── Intensity multipliers by difficulty ────────────────────────────────
  static const Map<Difficulty, double> _intensityMultiplier = {
    Difficulty.beginner: 0.85,
    Difficulty.intermediate: 1.00,
    Difficulty.advanced: 1.20,
  };

  /// Returns estimated calories burned (kcal) for a completed workout session.
  ///
  /// [focus]            — user's training preference (calisthenics / bodybuilding / hybrid)
  /// [weightKg]         — user's body weight in kg
  /// [durationMinutes]  — actual session duration
  /// [difficulty]       — workout difficulty level
  static int calculate({
    required TrainingFocus focus,
    required double weightKg,
    required int durationMinutes,
    required Difficulty difficulty,
  }) {
    if (durationMinutes <= 0 || weightKg <= 0) return 0;

    final met = _baseMet[focus] ?? 5.0;
    final multiplier = _intensityMultiplier[difficulty] ?? 1.0;
    final hours = durationMinutes / 60.0;

    // Gross calorie expenditure (includes BMR during exercise)
    final gross = met * weightKg * hours * multiplier;

    // Clamp to a physiologically plausible range
    return gross.round().clamp(50, 1200);
  }

  /// Returns the MET string label for display in the UI.
  static String intensityLabel(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.beginner:
        return 'Hafif';
      case Difficulty.intermediate:
        return 'Orta';
      case Difficulty.advanced:
        return 'Yoğun';
    }
  }
}
