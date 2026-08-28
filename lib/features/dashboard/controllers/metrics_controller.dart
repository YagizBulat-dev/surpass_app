import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/macro_model.dart';

class DailyMetrics {
  final int caloriesConsumed;
  final int caloriesBurned;
  final int calorieGoal;
  final MacroModel macrosConsumed;
  final MacroModel macroGoals;
  final double waterLiters;
  final double waterGoalLiters;
  final int streakDays;
  final bool workoutCompleted;
  final int activeMinutes;
  final String aiInsight;
  final String lastWorkoutName;
  final int lastWorkoutDuration;

  const DailyMetrics({
    required this.caloriesConsumed,
    required this.caloriesBurned,
    required this.calorieGoal,
    required this.macrosConsumed,
    required this.macroGoals,
    required this.waterLiters,
    required this.waterGoalLiters,
    required this.streakDays,
    required this.workoutCompleted,
    required this.activeMinutes,
    required this.aiInsight,
    required this.lastWorkoutName,
    required this.lastWorkoutDuration,
  });

  const DailyMetrics.zero()
      : caloriesConsumed = 0,
        caloriesBurned = 0,
        calorieGoal = 2500,
        macrosConsumed = const MacroModel(),
        macroGoals = const MacroModel(protein: 180, carbs: 280, fat: 65),
        waterLiters = 0,
        waterGoalLiters = 3.0,
        streakDays = 0,
        workoutCompleted = false,
        activeMinutes = 0,
        aiInsight = '',
        lastWorkoutName = '',
        lastWorkoutDuration = 0;

  double get calorieProgress => calorieGoal > 0 ? caloriesConsumed / calorieGoal : 0;
  int get netCalories => caloriesConsumed - caloriesBurned;
  int get remainingCalories => calorieGoal - netCalories;
  double get proteinProgress => macroGoals.protein > 0 ? macrosConsumed.protein / macroGoals.protein : 0;
  double get carbsProgress => macroGoals.carbs > 0 ? macrosConsumed.carbs / macroGoals.carbs : 0;
  double get fatProgress => macroGoals.fat > 0 ? macrosConsumed.fat / macroGoals.fat : 0;
  double get waterProgress => waterGoalLiters > 0 ? waterLiters / waterGoalLiters : 0;

  Map<String, dynamic> toJson() => {
        'caloriesConsumed': caloriesConsumed,
        'caloriesBurned': caloriesBurned,
        'calorieGoal': calorieGoal,
        'macrosConsumed': {'protein': macrosConsumed.protein, 'carbs': macrosConsumed.carbs, 'fat': macrosConsumed.fat},
        'macroGoals': {'protein': macroGoals.protein, 'carbs': macroGoals.carbs, 'fat': macroGoals.fat},
        'waterLiters': waterLiters,
        'waterGoalLiters': waterGoalLiters,
        'streakDays': streakDays,
        'workoutCompleted': workoutCompleted,
        'activeMinutes': activeMinutes,
        'aiInsight': aiInsight,
        'lastWorkoutName': lastWorkoutName,
        'lastWorkoutDuration': lastWorkoutDuration,
      };

  factory DailyMetrics.fromJson(Map<String, dynamic> json) => DailyMetrics(
        caloriesConsumed: json['caloriesConsumed'] ?? 0,
        caloriesBurned: json['caloriesBurned'] ?? 0,
        calorieGoal: json['calorieGoal'] ?? 2500,
        macrosConsumed: MacroModel(
          protein: (json['macrosConsumed']?['protein'] ?? 0).toDouble(),
          carbs: (json['macrosConsumed']?['carbs'] ?? 0).toDouble(),
          fat: (json['macrosConsumed']?['fat'] ?? 0).toDouble(),
        ),
        macroGoals: MacroModel(
          protein: (json['macroGoals']?['protein'] ?? 180).toDouble(),
          carbs: (json['macroGoals']?['carbs'] ?? 280).toDouble(),
          fat: (json['macroGoals']?['fat'] ?? 65).toDouble(),
        ),
        waterLiters: (json['waterLiters'] ?? 0).toDouble(),
        waterGoalLiters: (json['waterGoalLiters'] ?? 3.0).toDouble(),
        streakDays: json['streakDays'] ?? 0,
        workoutCompleted: json['workoutCompleted'] ?? false,
        activeMinutes: json['activeMinutes'] ?? 0,
        aiInsight: json['aiInsight'] ?? '',
        lastWorkoutName: json['lastWorkoutName'] ?? '',
        lastWorkoutDuration: json['lastWorkoutDuration'] ?? 0,
      );

  factory DailyMetrics.fromDailyStatsEntry(dynamic entry, {int streakDays = 0}) {
    return DailyMetrics(
      caloriesConsumed: entry.caloriesConsumed,
      caloriesBurned: entry.caloriesBurned,
      calorieGoal: entry.calorieGoal,
      macrosConsumed: entry.macros,
      macroGoals: const MacroModel(protein: 180, carbs: 280, fat: 65),
      waterLiters: entry.waterLiters,
      waterGoalLiters: 3.0,
      streakDays: streakDays,
      workoutCompleted: entry.workoutCompleted,
      activeMinutes: entry.activeMinutes,
      aiInsight: entry.aiInsight ?? '',
      lastWorkoutName: entry.lastWorkoutName,
      lastWorkoutDuration: entry.lastWorkoutDuration,
    );
  }
}

class MetricsController extends StateNotifier<AsyncValue<DailyMetrics>> {
  final Ref _ref;

  MetricsController(this._ref) : super(const AsyncLoading()) {
    _loadMetrics();
  }

  Future<void> _loadMetrics() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      state = const AsyncData(DailyMetrics.zero());
      return;
    }

    final hive = _ref.read(hiveServiceProvider);

    // 1. Try Hive first (instant)
    final cached = hive.insights.get('${userId}_metrics');
    if (cached != null) {
      state = AsyncData(DailyMetrics.fromJson(cached as Map<String, dynamic>));
    }

    // 2. Sync from Firestore in background
    try {
      final firestore = _ref.read(firestoreServiceProvider);
      final data = await firestore.readDoc(firestore.metricsDoc(userId));

      if (data != null) {
        state = AsyncData(DailyMetrics.fromJson(data));
        // Update Hive cache
        await hive.insights.put('${userId}_metrics', data);
        return;
      }

      if (cached == null) {
        state = const AsyncData(DailyMetrics.zero());
      }
    } catch (_) {
      if (cached == null) {
        state = const AsyncData(DailyMetrics.zero());
      }
    }
  }

  Future<void> _saveMetrics() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null || state.valueOrNull == null) return;

    final firestore = _ref.read(firestoreServiceProvider);
    final hive = _ref.read(hiveServiceProvider);

    final data = state.value!.toJson();

    // 1. Write to Hive immediately
    await hive.insights.put('${userId}_metrics', data);

    // 2. Sync to Firestore
    await firestore.writeDoc(firestore.metricsDoc(userId), data);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    await _loadMetrics();
  }
}

final metricsControllerProvider =
    StateNotifierProvider<MetricsController, AsyncValue<DailyMetrics>>((ref) {
  return MetricsController(ref);
});
