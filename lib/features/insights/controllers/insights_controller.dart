import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/daily_stats/controllers/daily_stats_notifier.dart';
import '../../../shared/models/daily_stats_entry.dart';

class InsightsState {
  final int weeklyCaloriesBurned;
  final int weeklyWorkouts;
  final int weeklyActiveMinutes;
  final List<int> dailyCaloriesBurned; // 7-day breakdown (Mon-Sun)
  final List<int> dailyCaloriesConsumed; // 7-day breakdown (Mon-Sun)
  final double weeklyCaloriesConsumed;
  final double weeklyProteinG;
  final double weeklyCarbsG;
  final double weeklyFatG;
  final int avgCaloriesBurnedPerDay;
  final int avgCaloriesConsumedPerDay;
  final bool isAggregating;
  final int selectedDayIndex; // -1 = none, 0-6 = Mon-Sun

  const InsightsState({
    required this.weeklyCaloriesBurned,
    required this.weeklyWorkouts,
    required this.weeklyActiveMinutes,
    required this.dailyCaloriesBurned,
    required this.dailyCaloriesConsumed,
    required this.weeklyCaloriesConsumed,
    required this.weeklyProteinG,
    required this.weeklyCarbsG,
    required this.weeklyFatG,
    required this.avgCaloriesBurnedPerDay,
    required this.avgCaloriesConsumedPerDay,
    required this.isAggregating,
    this.selectedDayIndex = -1,
  });

  factory InsightsState.zero() => const InsightsState(
        weeklyCaloriesBurned: 0,
        weeklyWorkouts: 0,
        weeklyActiveMinutes: 0,
        dailyCaloriesBurned: [0, 0, 0, 0, 0, 0, 0],
        dailyCaloriesConsumed: [0, 0, 0, 0, 0, 0, 0],
        weeklyCaloriesConsumed: 0,
        weeklyProteinG: 0,
        weeklyCarbsG: 0,
        weeklyFatG: 0,
        avgCaloriesBurnedPerDay: 0,
        avgCaloriesConsumedPerDay: 0,
        isAggregating: false,
      );

  bool get hasData =>
      weeklyCaloriesBurned > 0 ||
      weeklyWorkouts > 0 ||
      weeklyCaloriesConsumed > 0;

  int get weeklyDeficit =>
      weeklyCaloriesConsumed.toInt() - weeklyCaloriesBurned;

  bool get isWeeklyDeficit => weeklyDeficit < 0;

  bool get hasSelectedDay => selectedDayIndex >= 0 && selectedDayIndex < 7;

  /// Returns (consumed, burned, remaining) for the selected day.
  /// If no day is selected, returns null.
  ({int consumed, int burned, int remaining})? get selectedDayData {
    if (!hasSelectedDay) return null;
    final consumed = dailyCaloriesConsumed[selectedDayIndex];
    final burned = dailyCaloriesBurned[selectedDayIndex];
    return (consumed: consumed, burned: burned, remaining: 2500 - consumed - burned);
  }

  InsightsState copyWith({
    int? weeklyCaloriesBurned,
    int? weeklyWorkouts,
    int? weeklyActiveMinutes,
    List<int>? dailyCaloriesBurned,
    List<int>? dailyCaloriesConsumed,
    double? weeklyCaloriesConsumed,
    double? weeklyProteinG,
    double? weeklyCarbsG,
    double? weeklyFatG,
    int? avgCaloriesBurnedPerDay,
    int? avgCaloriesConsumedPerDay,
    bool? isAggregating,
    int? selectedDayIndex,
  }) {
    return InsightsState(
      weeklyCaloriesBurned: weeklyCaloriesBurned ?? this.weeklyCaloriesBurned,
      weeklyWorkouts: weeklyWorkouts ?? this.weeklyWorkouts,
      weeklyActiveMinutes: weeklyActiveMinutes ?? this.weeklyActiveMinutes,
      dailyCaloriesBurned: dailyCaloriesBurned ?? this.dailyCaloriesBurned,
      dailyCaloriesConsumed: dailyCaloriesConsumed ?? this.dailyCaloriesConsumed,
      weeklyCaloriesConsumed: weeklyCaloriesConsumed ?? this.weeklyCaloriesConsumed,
      weeklyProteinG: weeklyProteinG ?? this.weeklyProteinG,
      weeklyCarbsG: weeklyCarbsG ?? this.weeklyCarbsG,
      weeklyFatG: weeklyFatG ?? this.weeklyFatG,
      avgCaloriesBurnedPerDay: avgCaloriesBurnedPerDay ?? this.avgCaloriesBurnedPerDay,
      avgCaloriesConsumedPerDay: avgCaloriesConsumedPerDay ?? this.avgCaloriesConsumedPerDay,
      isAggregating: isAggregating ?? this.isAggregating,
      selectedDayIndex: selectedDayIndex ?? this.selectedDayIndex,
    );
  }

  Map<String, dynamic> toJson() => {
        'weeklyCaloriesBurned': weeklyCaloriesBurned,
        'weeklyWorkouts': weeklyWorkouts,
        'weeklyActiveMinutes': weeklyActiveMinutes,
        'dailyCaloriesBurned': dailyCaloriesBurned,
        'dailyCaloriesConsumed': dailyCaloriesConsumed,
        'weeklyCaloriesConsumed': weeklyCaloriesConsumed,
        'weeklyProteinG': weeklyProteinG,
        'weeklyCarbsG': weeklyCarbsG,
        'weeklyFatG': weeklyFatG,
        'avgCaloriesBurnedPerDay': avgCaloriesBurnedPerDay,
        'avgCaloriesConsumedPerDay': avgCaloriesConsumedPerDay,
      };

  factory InsightsState.fromJson(Map<String, dynamic> json) => InsightsState(
        weeklyCaloriesBurned: json['weeklyCaloriesBurned'] ?? 0,
        weeklyWorkouts: json['weeklyWorkouts'] ?? 0,
        weeklyActiveMinutes: json['weeklyActiveMinutes'] ?? 0,
        dailyCaloriesBurned: (json['dailyCaloriesBurned'] as List<dynamic>?)
                ?.map((e) => (e as num).toInt())
                .toList() ??
            [0, 0, 0, 0, 0, 0, 0],
        dailyCaloriesConsumed: (json['dailyCaloriesConsumed'] as List<dynamic>?)
                ?.map((e) => (e as num).toInt())
                .toList() ??
            [0, 0, 0, 0, 0, 0, 0],
        weeklyCaloriesConsumed: (json['weeklyCaloriesConsumed'] ?? 0).toDouble(),
        weeklyProteinG: (json['weeklyProteinG'] ?? 0).toDouble(),
        weeklyCarbsG: (json['weeklyCarbsG'] ?? 0).toDouble(),
        weeklyFatG: (json['weeklyFatG'] ?? 0).toDouble(),
        avgCaloriesBurnedPerDay: json['avgCaloriesBurnedPerDay'] ?? 0,
        avgCaloriesConsumedPerDay: json['avgCaloriesConsumedPerDay'] ?? 0,
        isAggregating: false,
      );
}

class InsightsController extends StateNotifier<InsightsState> {
  final Ref _ref;

  InsightsController(this._ref) : super(InsightsState.zero()) {
    _aggregateFromDailyStats();

    // Listen for real-time changes so the Insights page stays up to date
    _ref.listen(dailyStatsNotifierProvider, (_, __) {
      _aggregateFromDailyStats();
    });
  }

  void selectDay(int index) {
    if (state.selectedDayIndex == index) {
      // Tap again to deselect
      state = state.copyWith(selectedDayIndex: -1);
    } else {
      state = state.copyWith(selectedDayIndex: index);
    }
  }

  void clearSelection() {
    state = state.copyWith(selectedDayIndex: -1);
  }

  /// Aggregates last 7 days of DailyStatsEntry from Hive/Firestore
  /// to compute real weekly insights.
  Future<void> _aggregateFromDailyStats() async {
    final prevSelected = state.selectedDayIndex;
    state = state.copyWith(isAggregating: true);

    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      state = InsightsState.zero();
      return;
    }

    final hive = _ref.read(hiveServiceProvider);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    int totalCaloriesBurned = 0;
    int totalWorkouts = 0;
    int totalActiveMinutes = 0;
    double totalCaloriesConsumed = 0;
    double totalProteinG = 0;
    double totalCarbsG = 0;
    double totalFatG = 0;
    final dailyCaloriesBurned = <int>[0, 0, 0, 0, 0, 0, 0]; // Mon-Sun
    final dailyCaloriesConsumed = <int>[0, 0, 0, 0, 0, 0, 0];

    for (int i = 6; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final dateKey =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final key = '${userId}_$dateKey';

      final raw = hive.dailyStats.get(key);
      if (raw != null) {
        final entry = DailyStatsEntry.fromMap(raw);
        totalCaloriesBurned += entry.caloriesBurned;
        totalCaloriesConsumed += entry.caloriesConsumed;
        totalProteinG += entry.proteinG;
        totalCarbsG += entry.carbsG;
        totalFatG += entry.fatG;
        totalActiveMinutes += entry.activeMinutes;
        if (entry.workoutCompleted) totalWorkouts++;

        final dayIndex = date.weekday - 1; // Mon=0, Sun=6
        dailyCaloriesBurned[dayIndex] += entry.caloriesBurned;
        dailyCaloriesConsumed[dayIndex] += entry.caloriesConsumed;
      }
    }

    state = state.copyWith(
      weeklyCaloriesBurned: totalCaloriesBurned,
      weeklyWorkouts: totalWorkouts,
      weeklyActiveMinutes: totalActiveMinutes,
      dailyCaloriesBurned: dailyCaloriesBurned,
      dailyCaloriesConsumed: dailyCaloriesConsumed,
      weeklyCaloriesConsumed: totalCaloriesConsumed,
      weeklyProteinG: totalProteinG,
      weeklyCarbsG: totalCarbsG,
      weeklyFatG: totalFatG,
      avgCaloriesBurnedPerDay: totalCaloriesBurned ~/ 7,
      avgCaloriesConsumedPerDay: totalCaloriesConsumed ~/ 7,
      isAggregating: false,
      selectedDayIndex: prevSelected,
    );

    // Cache aggregated insights in Hive
    _cacheInsights(userId);
  }

  void _cacheInsights(String userId) {
    final hive = _ref.read(hiveServiceProvider);
    hive.insights.put('${userId}_weekly', state.toJson());
  }

  Future<void> refresh() async {
    await _aggregateFromDailyStats();
  }
}

final insightsControllerProvider =
    StateNotifierProvider<InsightsController, InsightsState>((ref) {
  return InsightsController(ref);
});
