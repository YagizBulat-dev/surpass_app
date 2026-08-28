import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/daily_stats/controllers/daily_stats_notifier.dart';
import '../../../shared/models/daily_stats_entry.dart';

/// Generates proactive AI-powered insights by analyzing the user's
/// nutrition and workout data patterns.
class InsightGenerator {
  final Ref _ref;
  DateTime _lastGenerationTime = DateTime.fromMillisecondsSinceEpoch(0);

  InsightGenerator(this._ref);

  /// Generates an insight if enough time has passed since the last generation.
  /// Returns the insight string, or null if generation was skipped.
  Future<String?> generateIfStale({Duration cooldown = const Duration(minutes: 30)}) async {
    final now = DateTime.now();
    if (now.difference(_lastGenerationTime) < cooldown) return null;

    final insight = await generate();
    _lastGenerationTime = now;
    return insight;
  }

  /// Generates a proactive insight based on recent data patterns.
  Future<String> generate() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return '';

    final hive = _ref.read(hiveServiceProvider);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Collect last 3 days of data for pattern analysis
    final recentEntries = <DailyStatsEntry>[];
    for (int i = 2; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final dateKey =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final key = '${userId}_$dateKey';
      final raw = hive.dailyStats.get(key);
      if (raw != null) {
        recentEntries.add(DailyStatsEntry.fromMap(raw));
      }
    }

    if (recentEntries.isEmpty) return _welcomeInsight();

    final todayEntry = recentEntries.last;
    final insight = _analyzePatterns(todayEntry, recentEntries);

    // Persist insight to DailyStatsEntry
    _ref.read(dailyStatsNotifierProvider.notifier).updateInsight(insight);

    return insight;
  }

  String _analyzePatterns(DailyStatsEntry today, List<DailyStatsEntry> recent) {
    // Check for severe under-eating with active workouts
    final recentWorkoutDays = recent.where((e) => e.workoutCompleted).length;
    final recentAvgIntake = recent.isEmpty
        ? 0.0
        : recent.map((e) => e.caloriesConsumed).reduce((a, b) => a + b) / recent.length;

    if (recentWorkoutDays >= 2 && recentAvgIntake < 1200) {
      return 'Warning: Your calorie intake has been below 1200 kcal while training. This can lead to muscle loss and fatigue. Consider increasing your meals.';
    }

    // Check for protein deficit
    final recentAvgProtein = recent.isEmpty
        ? 0.0
        : recent.map((e) => e.proteinG).reduce((a, b) => a + b) / recent.length;

    if (recentAvgProtein < 100 && recentWorkoutDays >= 1) {
      return 'Your protein intake has been below 100g on training days. Aim for at least 1.6g per kg of body weight for optimal recovery.';
    }

    // Check for consecutive deficit
    int deficitDays = 0;
    for (final entry in recent.reversed) {
      if (entry.isInDeficit) {
        deficitDays++;
      } else {
        break;
      }
    }

    if (deficitDays >= 3) {
      return 'You have been in a calorie deficit for $deficitDays consecutive days. Great consistency! Consider a refeed day if you feel low on energy.';
    }

    // Check for no workouts
    if (recentWorkoutDays == 0) {
      return 'You have not completed a workout in the last 3 days. Even a short session can maintain your momentum. Ready to get back on track?';
    }

    // Check for hydration deficit (after 6pm, less than 50% of goal)
    final now = DateTime.now();
    if (now.hour >= 18 && today.waterLiters < today.waterGoalLiters * 0.5) {
      final deficit = (today.waterGoalLiters - today.waterLiters).toStringAsFixed(1);
      return 'You are $deficit liters behind on your water intake. Dehydration can cause muscle cramps and reduced performance. Drink water throughout the evening.';
    }

    // Post-workout hydration reminder
    if (today.workoutCompleted && today.caloriesBurned > 400 && today.waterLiters < today.waterGoalLiters * 0.7) {
      return 'After burning ${today.caloriesBurned} kcal today, your body needs at least 500ml more water to aid recovery and prevent cramps.';
    }

    // Today's specific insight
    final remaining = today.calorieGoal - today.caloriesConsumed + today.caloriesBurned;
    if (today.workoutCompleted && remaining > 0) {
      return 'Great workout! You burned ${today.caloriesBurned} kcal today. You have $remaining kcal remaining — fuel your recovery with a protein-rich meal.';
    }

    if (today.caloriesConsumed > today.calorieGoal + 200) {
      return 'You have exceeded your calorie goal by ${today.caloriesConsumed - today.calorieGoal} kcal today. Consider lighter meals for the rest of the day.';
    }

    if (remaining > 0) {
      return 'You have $remaining kcal remaining today. Stay hydrated and prioritize protein for your last meals.';
    }

    return _welcomeInsight();
  }

  String _welcomeInsight() {
    return 'Welcome! Start logging your meals and workouts to receive personalized AI insights about your nutrition and training.';
  }
}

final insightGeneratorProvider = Provider<InsightGenerator>((ref) {
  return InsightGenerator(ref);
});
