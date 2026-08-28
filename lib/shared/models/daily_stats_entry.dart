import '../../../shared/models/macro_model.dart';

/// Plain-Dart model stored in Hive as a [Map].
/// No code generation needed — serialisation is manual JSON-like via [toMap] / [fromMap].
class DailyStatsEntry {
  final String dateKey;   // "2026-07-29"
  final String userId;

  // ── Nutrition (fed by NutritionController) ──
  final int caloriesConsumed;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final double waterLiters;

  // ── Workout (fed by WorkoutController via MET) ──
  final int caloriesBurned;
  final int activeMinutes;
  final bool workoutCompleted;

  // ── Latest workout context for Dashboard ──
  final String lastWorkoutName;
  final int lastWorkoutDuration;
  final String lastWorkoutFocus;

  // ── Goal ──
  final int calorieGoal;
  final double waterGoalLiters;

  // ── AI Insight ──
  final String? aiInsight;

  const DailyStatsEntry({
    required this.dateKey,
    required this.userId,
    this.caloriesConsumed = 0,
    this.proteinG = 0,
    this.carbsG = 0,
    this.fatG = 0,
    this.waterLiters = 0,
    this.caloriesBurned = 0,
    this.activeMinutes = 0,
    this.workoutCompleted = false,
    this.lastWorkoutName = '',
    this.lastWorkoutDuration = 0,
    this.lastWorkoutFocus = '',
    this.calorieGoal = 2500,
    this.waterGoalLiters = 3.0,
    this.aiInsight,
  });

  // ── Computed ───────────────────────────────
  /// Calories in minus calories burned.
  int get netCalories => caloriesConsumed - caloriesBurned;

  /// Remaining budget to hit goal (negative = over goal).
  int get calorieBalance => calorieGoal - netCalories;

  bool get isInDeficit => netCalories < calorieGoal;

  double get waterProgress =>
      waterGoalLiters > 0 ? (waterLiters / waterGoalLiters).clamp(0.0, 1.0) : 0.0;

  bool get isHydrated => waterLiters >= waterGoalLiters;

  MacroModel get macros =>
      MacroModel(protein: proteinG, carbs: carbsG, fat: fatG);

  // ── Factory ────────────────────────────────
  factory DailyStatsEntry.zero({required String dateKey, required String userId, int calorieGoal = 2500, double weightKg = 75}) {
    return DailyStatsEntry(
      dateKey: dateKey,
      userId: userId,
      calorieGoal: calorieGoal,
      waterGoalLiters: _calculateWaterGoal(weightKg, 0),
    );
  }

  static double _calculateWaterGoal(double weightKg, int activeMinutes) {
    double base = weightKg * 0.035;
    if (activeMinutes > 45) {
      base += 0.5;
    } else if (activeMinutes > 20) {
      base += 0.25;
    }
    return base;
  }

  // ── Hive serialisation ─────────────────────
  Map<String, dynamic> toMap() => {
        'dateKey': dateKey,
        'userId': userId,
        'caloriesConsumed': caloriesConsumed,
        'proteinG': proteinG,
        'carbsG': carbsG,
        'fatG': fatG,
        'waterLiters': waterLiters,
        'waterGoalLiters': waterGoalLiters,
        'caloriesBurned': caloriesBurned,
        'activeMinutes': activeMinutes,
        'workoutCompleted': workoutCompleted,
        'lastWorkoutName': lastWorkoutName,
        'lastWorkoutDuration': lastWorkoutDuration,
        'lastWorkoutFocus': lastWorkoutFocus,
        'calorieGoal': calorieGoal,
        'aiInsight': aiInsight,
      };

  factory DailyStatsEntry.fromMap(Map<dynamic, dynamic> map) {
    return DailyStatsEntry(
      dateKey: map['dateKey'] as String? ?? '',
      userId: map['userId'] as String? ?? '',
      caloriesConsumed: (map['caloriesConsumed'] as num?)?.toInt() ?? 0,
      proteinG: (map['proteinG'] as num?)?.toDouble() ?? 0,
      carbsG: (map['carbsG'] as num?)?.toDouble() ?? 0,
      fatG: (map['fatG'] as num?)?.toDouble() ?? 0,
      waterLiters: (map['waterLiters'] as num?)?.toDouble() ?? 0,
      waterGoalLiters: (map['waterGoalLiters'] as num?)?.toDouble() ?? 3.0,
      caloriesBurned: (map['caloriesBurned'] as num?)?.toInt() ?? 0,
      activeMinutes: (map['activeMinutes'] as num?)?.toInt() ?? 0,
      workoutCompleted: map['workoutCompleted'] as bool? ?? false,
      lastWorkoutName: map['lastWorkoutName'] as String? ?? '',
      lastWorkoutDuration: (map['lastWorkoutDuration'] as num?)?.toInt() ?? 0,
      lastWorkoutFocus: map['lastWorkoutFocus'] as String? ?? '',
      calorieGoal: (map['calorieGoal'] as num?)?.toInt() ?? 2500,
      aiInsight: map['aiInsight'] as String?,
    );
  }

  DailyStatsEntry copyWith({
    int? caloriesConsumed,
    double? proteinG,
    double? carbsG,
    double? fatG,
    double? waterLiters,
    double? waterGoalLiters,
    int? caloriesBurned,
    int? activeMinutes,
    bool? workoutCompleted,
    String? lastWorkoutName,
    int? lastWorkoutDuration,
    String? lastWorkoutFocus,
    int? calorieGoal,
    String? aiInsight,
  }) {
    return DailyStatsEntry(
      dateKey: dateKey,
      userId: userId,
      caloriesConsumed: caloriesConsumed ?? this.caloriesConsumed,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
      waterLiters: waterLiters ?? this.waterLiters,
      waterGoalLiters: waterGoalLiters ?? this.waterGoalLiters,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      activeMinutes: activeMinutes ?? this.activeMinutes,
      workoutCompleted: workoutCompleted ?? this.workoutCompleted,
      lastWorkoutName: lastWorkoutName ?? this.lastWorkoutName,
      lastWorkoutDuration: lastWorkoutDuration ?? this.lastWorkoutDuration,
      lastWorkoutFocus: lastWorkoutFocus ?? this.lastWorkoutFocus,
      calorieGoal: calorieGoal ?? this.calorieGoal,
      aiInsight: aiInsight,
    );
  }
}
