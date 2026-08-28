import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/dashboard/controllers/metrics_controller.dart';
import '../../../features/insights/data/insight_generator.dart';
import '../../../features/nutrition/controllers/nutrition_controller.dart';
import '../../../shared/models/daily_stats_entry.dart';
import '../../../shared/models/workout_model.dart';

// ── State ────────────────────────────────────────────────────────────────────

class DailyStatsState {
  final DailyStatsEntry entry;
  final bool isSyncing;
  final String? syncError;

  const DailyStatsState({
    required this.entry,
    this.isSyncing = false,
    this.syncError,
  });

  DailyStatsState copyWith({
    DailyStatsEntry? entry,
    bool? isSyncing,
    String? syncError,
  }) {
    return DailyStatsState(
      entry: entry ?? this.entry,
      isSyncing: isSyncing ?? this.isSyncing,
      syncError: syncError ?? this.syncError,
    );
  }

  // ── Convenience pass-throughs ───────────────────────────────────────────
  int get caloriesConsumed => entry.caloriesConsumed;
  int get caloriesBurned => entry.caloriesBurned;
  int get calorieGoal => entry.calorieGoal;
  int get netCalories => entry.netCalories;
  int get calorieBalance => entry.calorieBalance;
  bool get isInDeficit => entry.isInDeficit;
  int get activeMinutes => entry.activeMinutes;
  bool get workoutCompleted => entry.workoutCompleted;
  double get waterLiters => entry.waterLiters;
}

// ── Notifier ─────────────────────────────────────────────────────────────────

/// Central coordinator for the Surpass ecosystem.
///
/// Both [NutritionController] and [WorkoutController] call into this notifier
/// whenever state changes that affect the daily calorie balance. This ensures
/// the dashboard, insights, and AI context always reflect a consistent picture.
///
/// Persistence strategy:
///   1. Hive  → immediate write (offline-first, zero latency)
///   2. Firestore → debounced background sync
class DailyStatsNotifier extends StateNotifier<DailyStatsState> {
  final Ref _ref;

  DailyStatsNotifier(this._ref)
      : super(DailyStatsState(
          entry: DailyStatsEntry.zero(
            dateKey: _todayKey(),
            userId: '',
          ),
        )) {
    _init();
  }

  // ── Init ──────────────────────────────────────────────────────────────────

  Future<void> _init() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final key = _todayKey();

    // 1. Try Hive first (instant)
    final hive = _ref.read(hiveServiceProvider);
    final raw = hive.dailyStats.get('${userId}_$key');

    DailyStatsEntry entry;
    if (raw != null) {
      entry = DailyStatsEntry.fromMap(raw);
    } else {
      // 2. Fallback: try Firestore (network)
      final firestore = _ref.read(firestoreServiceProvider);
      final data = await firestore.readDoc(firestore.dailyStatsDoc(userId, key));
      if (data != null) {
        entry = DailyStatsEntry.fromMap(data);
        // Warm the Hive cache
        await hive.dailyStats.put('${userId}_$key', entry.toMap());
      } else {
        // No data yet — start with zeroed entry, calculate water goal from user weight
        final userWeight = _ref.read(authControllerProvider).valueOrNull?.biometrics.weightKg ?? 75.0;
        final waterGoal = userWeight * 0.035;
        entry = DailyStatsEntry(
          dateKey: key,
          userId: userId,
          waterGoalLiters: waterGoal,
        );
      }
    }

    state = DailyStatsState(entry: entry);
  }

  /// Called by [NutritionController] every time a meal is added or removed.
  /// Re-computes all nutrition fields from the current [NutritionState].
  Future<void> onNutritionChanged(NutritionState nutritionState) async {
    final updated = state.entry.copyWith(
      caloriesConsumed: nutritionState.caloriesConsumed,
      proteinG: nutritionState.proteinConsumed,
      carbsG: nutritionState.carbsConsumed,
      fatG: nutritionState.fatConsumed,
      waterLiters: nutritionState.waterLiters,
      calorieGoal: nutritionState.calorieGoal,
    );
    state = state.copyWith(entry: updated);
    await _persist(updated);
  }

  // ── Public API: Workout Hook ──────────────────────────────────────────────

  /// Called by [WorkoutController] when a workout session is completed.
  /// [caloriesBurned] is the MET-calculated value.
  Future<void> onWorkoutCompleted({
    required WorkoutModel workout,
    required int caloriesBurned,
  }) async {
    final updated = state.entry.copyWith(
      caloriesBurned: state.entry.caloriesBurned + caloriesBurned,
      activeMinutes: state.entry.activeMinutes + workout.estimatedDurationMinutes,
      workoutCompleted: true,
      lastWorkoutName: workout.name,
      lastWorkoutDuration: workout.estimatedDurationMinutes,
      lastWorkoutFocus: workout.focus,
    );
    state = state.copyWith(entry: updated);
    await _persist(updated);
  }

  /// Called by [WorkoutController.addWorkout() for manually added workouts.
  /// Updates calorie burn and workout context without overriding existing burn.
  Future<void> onWorkoutAdded({
    required WorkoutModel workout,
    required int caloriesBurned,
  }) async {
    final updated = state.entry.copyWith(
      caloriesBurned: state.entry.caloriesBurned + caloriesBurned,
      activeMinutes: state.entry.activeMinutes + workout.estimatedDurationMinutes,
      workoutCompleted: true,
      lastWorkoutName: workout.name,
      lastWorkoutDuration: workout.estimatedDurationMinutes,
      lastWorkoutFocus: workout.focus,
    );
    state = state.copyWith(entry: updated);
    await _persist(updated);
  }

  /// Called when a workout is deleted — subtracts its calorie burn and active minutes.
  Future<void> onWorkoutDeleted({
    required int caloriesBurned,
    required int durationMinutes,
  }) async {
    final updated = state.entry.copyWith(
      caloriesBurned: (state.entry.caloriesBurned - caloriesBurned).clamp(0, 99999),
      activeMinutes: (state.entry.activeMinutes - durationMinutes).clamp(0, 99999),
    );
    state = state.copyWith(entry: updated);
    await _persist(updated);
  }

  /// Update the AI-generated insight text for today.
  Future<void> updateInsight(String insight) async {
    final updated = state.entry.copyWith(aiInsight: insight);
    state = state.copyWith(entry: updated);
    await _persist(updated);
  }

  // ── Public API: Hydration Hook ────────────────────────────────────────

  /// Called by [HydrationController] when water intake changes.
  Future<void> onHydrationChanged(double liters) async {
    final updated = state.entry.copyWith(waterLiters: liters);
    state = state.copyWith(entry: updated);
    await _persist(updated);
  }

  /// Called by [HydrationController] when the daily water goal is recalculated.
  Future<void> onHydrationGoalChanged(double goalLiters) async {
    final updated = state.entry.copyWith(waterGoalLiters: goalLiters);
    state = state.copyWith(entry: updated);
    await _persist(updated);
  }

  // ── Persistence ───────────────────────────────────────────────────────────

  Future<void> _persist(DailyStatsEntry entry) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final hive = _ref.read(hiveServiceProvider);
    final map = entry.toMap();

    // 1. Hive — synchronous, always succeeds
    await hive.dailyStats.put('${userId}_${entry.dateKey}', map);

    // 2. Firestore — best-effort, fire-and-forget
    _syncToFirestore(userId, entry.dateKey, map);

    // 3. Sync to metrics/daily doc so DashboardMetricsController reads real data
    _syncToMetrics(userId, entry);

    // 4. Refresh MetricsController so dashboard UI updates immediately
    _ref.read(metricsControllerProvider.notifier).refresh();

    // 5. Generate AI insight (debounced, no-op if called recently)
    _generateInsight();
  }

  void _generateInsight() {
    final generator = _ref.read(insightGeneratorProvider);
    generator.generateIfStale().catchError(
        (e) {
      print('[DailyStatsNotifier] Insight generation error: $e');
      return null;
    });
  }

  void _syncToFirestore(
      String userId, String dateKey, Map<String, dynamic> data) {
    final firestore = _ref.read(firestoreServiceProvider);
    firestore
        .writeDoc(firestore.dailyStatsDoc(userId, dateKey), data)
        .catchError((e) => print('[DailyStatsNotifier] Firestore sync error: $e'));
  }

  void _syncToMetrics(String userId, DailyStatsEntry entry) {
    final firestore = _ref.read(firestoreServiceProvider);
    final metricsData = {
      'caloriesConsumed': entry.caloriesConsumed,
      'calorieGoal': entry.calorieGoal,
      'macrosConsumed': {
        'protein': entry.proteinG,
        'carbs': entry.carbsG,
        'fat': entry.fatG,
      },
      'waterLiters': entry.waterLiters,
      'waterGoalLiters': entry.waterGoalLiters,
      'caloriesBurned': entry.caloriesBurned,
      'activeMinutes': entry.activeMinutes,
      'workoutCompleted': entry.workoutCompleted,
      'lastWorkoutName': entry.lastWorkoutName,
      'lastWorkoutDuration': entry.lastWorkoutDuration,
      'lastWorkoutFocus': entry.lastWorkoutFocus,
    };
    firestore
        .writeDoc(firestore.metricsDoc(userId), metricsData)
        .catchError((e) => print('[DailyStatsNotifier] Metrics sync error: $e'));
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  static String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  /// Reset to a fresh zero state — used on logout or date rollover.
  void reset() {
    final userId = _ref.read(currentUserIdProvider) ?? '';
    state = DailyStatsState(
      entry: DailyStatsEntry.zero(dateKey: _todayKey(), userId: userId),
    );
  }
}

// ── Provider ──────────────────────────────────────────────────────────────────

final dailyStatsNotifierProvider =
    StateNotifierProvider<DailyStatsNotifier, DailyStatsState>((ref) {
  return DailyStatsNotifier(ref);
});
