import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/daily_stats/controllers/daily_stats_notifier.dart';
import '../../../shared/models/meal_model.dart';
import '../../../shared/models/macro_model.dart';

class NutritionState {
  final DateTime selectedDate;
  final int calorieGoal;
  final MacroModel macroGoals;
  final List<MealModel> meals;
  final double waterLiters;
  final double waterGoalLiters;

  const NutritionState({
    required this.selectedDate,
    required this.calorieGoal,
    required this.macroGoals,
    required this.meals,
    required this.waterLiters,
    required this.waterGoalLiters,
  });

  factory NutritionState.zero() => NutritionState(
        selectedDate: DateTime.now(),
        calorieGoal: 2500,
        macroGoals: const MacroModel(protein: 180, carbs: 280, fat: 65),
        meals: const [],
        waterLiters: 0,
        waterGoalLiters: 3.0,
      );

  factory NutritionState.mock() {
    final now = DateTime.now();
    return NutritionState(
      selectedDate: now,
      calorieGoal: 2500,
      macroGoals: const MacroModel(protein: 180, carbs: 280, fat: 65),
      meals: [
        MealModel(
          id: 'mock-breakfast',
          name: 'Yumurta & Yulaf',
          type: MealType.breakfast,
          macros: const MacroModel(protein: 35, carbs: 45, fat: 18),
          calories: 473,
          ingredients: const [],
          loggedAt: DateTime(now.year, now.month, now.day, 8, 0),
        ),
        MealModel(
          id: 'mock-lunch',
          name: 'Tavuk & Pirinç',
          type: MealType.lunch,
          macros: const MacroModel(protein: 55, carbs: 65, fat: 15),
          calories: 615,
          ingredients: const [],
          loggedAt: DateTime(now.year, now.month, now.day, 12, 30),
        ),
        MealModel(
          id: 'mock-dinner',
          name: 'Somon & Salata',
          type: MealType.dinner,
          macros: const MacroModel(protein: 42, carbs: 30, fat: 22),
          calories: 506,
          ingredients: const [],
          loggedAt: DateTime(now.year, now.month, now.day, 19, 0),
        ),
      ],
      waterLiters: 1.8,
      waterGoalLiters: 3.0,
    );
  }

  int get caloriesConsumed => meals.fold(0, (sum, m) => sum + m.calories);
  double get calorieProgress =>
      calorieGoal > 0 ? caloriesConsumed / calorieGoal : 0;
  double get proteinConsumed =>
      meals.fold(0.0, (sum, m) => sum + m.macros.protein);
  double get carbsConsumed => meals.fold(0.0, (sum, m) => sum + m.macros.carbs);
  double get fatConsumed => meals.fold(0.0, (sum, m) => sum + m.macros.fat);

  Map<MealType, List<MealModel>> get mealsByType =>
      groupBy(meals, (MealModel m) => m.type);

  MealModel? get lastMeal => meals.lastOrNull;

  NutritionState copyWith({
    DateTime? selectedDate,
    int? calorieGoal,
    MacroModel? macroGoals,
    List<MealModel>? meals,
    double? waterLiters,
    double? waterGoalLiters,
  }) {
    return NutritionState(
      selectedDate: selectedDate ?? this.selectedDate,
      calorieGoal: calorieGoal ?? this.calorieGoal,
      macroGoals: macroGoals ?? this.macroGoals,
      meals: meals ?? this.meals,
      waterLiters: waterLiters ?? this.waterLiters,
      waterGoalLiters: waterGoalLiters ?? this.waterGoalLiters,
    );
  }

  Map<String, dynamic> toJson() => {
        'calorieGoal': calorieGoal,
        'macroGoals': {'protein': macroGoals.protein, 'carbs': macroGoals.carbs, 'fat': macroGoals.fat},
        'meals': meals.map((m) => m.toJson()).toList(),
        'waterLiters': waterLiters,
        'waterGoalLiters': waterGoalLiters,
      };

  factory NutritionState.fromJson(Map<String, dynamic> json) => NutritionState(
        selectedDate: DateTime.now(),
        calorieGoal: json['calorieGoal'] ?? 2500,
        macroGoals: MacroModel(
          protein: (json['macroGoals']?['protein'] ?? 180).toDouble(),
          carbs: (json['macroGoals']?['carbs'] ?? 280).toDouble(),
          fat: (json['macroGoals']?['fat'] ?? 65).toDouble(),
        ),
        meals: (json['meals'] as List<dynamic>?)
                ?.map((m) => MealModel.fromJson(m as Map<String, dynamic>))
                .toList() ??
            [],
        waterLiters: (json['waterLiters'] ?? 0).toDouble(),
        waterGoalLiters: (json['waterGoalLiters'] ?? 3.0).toDouble(),
      );
}

class NutritionController extends StateNotifier<NutritionState> {
  final Ref _ref;

  NutritionController(this._ref) : super(NutritionState.zero()) {
    _loadNutrition();
  }

  /// Date key helper: "YYYY-MM-DD"
  static String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  /// Hive key for per-date nutrition: "{userId}_{dateKey}"
  String _hiveKey(String userId, DateTime date) => '${userId}_${_dateKey(date)}';

  Future<void> _loadNutrition() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      state = NutritionState.zero();
      return;
    }

    final hive = _ref.read(hiveServiceProvider);
    final selectedDate = state.selectedDate;

    // 1. Try Hive first (instant) — per-date key
    final cached = hive.nutrition.get(_hiveKey(userId, selectedDate));
    if (cached != null) {
      state = NutritionState.fromJson(cached as Map<String, dynamic>)
          .copyWith(selectedDate: selectedDate);
    }

    // 2. Sync from Firestore in background — per-date document
    final firestore = _ref.read(firestoreServiceProvider);
    final dateKey = _dateKey(selectedDate);
    final data = await firestore.readDoc(firestore.nutritionDoc(userId, dateKey));

    if (data != null) {
      state = NutritionState.fromJson(data)
          .copyWith(selectedDate: selectedDate);
      // Update Hive cache
      await hive.nutrition.put(_hiveKey(userId, selectedDate), data);
      return;
    }

    // No data — keep Hive cache or zero
    if (cached == null) {
      state = NutritionState.zero().copyWith(selectedDate: selectedDate);
    }
  }

  Future<void> _saveNutrition() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final firestore = _ref.read(firestoreServiceProvider);
    final hive = _ref.read(hiveServiceProvider);

    final data = state.toJson();
    final selectedDate = state.selectedDate;

    // 1. Write to Hive immediately (offline-first) — per-date key
    await hive.nutrition.put(_hiveKey(userId, selectedDate), data);

    // 2. Sync to Firestore (fire-and-forget) — per-date document
    final dateKey = _dateKey(selectedDate);
    firestore.writeDoc(firestore.nutritionDoc(userId, dateKey), data);
  }

  /// Switch to a different date and reload meals for that day.
  void selectDate(DateTime date) {
    state = state.copyWith(selectedDate: date);
    _loadNutrition();
  }

  void logMeal(MealModel meal) {
    // Stamp the meal with the selected date's day (preserve time, use selected date's calendar day)
    final loggedAt = DateTime(
      state.selectedDate.year,
      state.selectedDate.month,
      state.selectedDate.day,
      meal.loggedAt.hour,
      meal.loggedAt.minute,
    );
    final stampedMeal = meal.copyWith(loggedAt: loggedAt);

    state = state.copyWith(meals: [...state.meals, stampedMeal]);
    _saveNutrition();
    // Notify central coordinator so Dashboard & DailyStats update instantly
    _ref.read(dailyStatsNotifierProvider.notifier).onNutritionChanged(state);
  }

  /// Remaining calories after subtracting both consumed AND workout burn.
  /// Positive = surplus, negative = deficit.
  int get remainingCalories {
    final burn = _ref.read(dailyStatsNotifierProvider).entry.caloriesBurned;
    return state.calorieGoal - state.caloriesConsumed - burn;
  }

  /// Whether user has eaten enough protein relative to workout intensity.
  bool get isProteinAdequate {
    final consumed = state.proteinConsumed;
    final burned = _ref.read(dailyStatsNotifierProvider).entry.caloriesBurned;
    // Rough: need ~1.6g per kg bodyweight; assume 75kg default
    final target = 120.0;
    return consumed >= target * 0.6 || burned < 200;
  }
}

final nutritionControllerProvider =
    StateNotifierProvider<NutritionController, NutritionState>((ref) {
  return NutritionController(ref);
});
