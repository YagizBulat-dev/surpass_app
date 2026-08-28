import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';
import '../../../core/providers.dart';
import '../../../core/utils/met_calculator.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/daily_stats/controllers/daily_stats_notifier.dart';
import '../../../features/nutrition/controllers/nutrition_controller.dart';
import '../../../shared/models/workout_model.dart';
import '../../../shared/models/workout_template.dart';
import '../../../shared/models/user_model.dart';

class WorkoutSessionState {
  final List<WorkoutModel> weeklyWorkouts;
  final List<WorkoutTemplate> savedTemplates;
  final WorkoutModel? activeWorkout;
  final int currentExerciseIndex;
  final int currentSetIndex;
  final int restTimerSeconds;
  final bool isResting;
  final bool isTimerRunning;

  const WorkoutSessionState({
    required this.weeklyWorkouts,
    this.savedTemplates = const [],
    this.activeWorkout,
    this.currentExerciseIndex = 0,
    this.currentSetIndex = 0,
    this.restTimerSeconds = 90,
    this.isResting = false,
    this.isTimerRunning = false,
  });

  factory WorkoutSessionState.empty() => const WorkoutSessionState(
        weeklyWorkouts: [],
      );

  factory WorkoutSessionState.mock() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return WorkoutSessionState(
      weeklyWorkouts: [
        WorkoutModel(
          id: 'mock-w1',
          name: 'Push Day',
          focus: 'bodybuilding',
          estimatedDurationMinutes: 55,
          estimatedCalorieBurn: 380,
          exercises: const [],
          difficulty: Difficulty.intermediate,
          scheduledDate: today.subtract(const Duration(days: 6)),
          isCompleted: true,
        ),
        WorkoutModel(
          id: 'mock-w2',
          name: 'Pull Day',
          focus: 'bodybuilding',
          estimatedDurationMinutes: 50,
          estimatedCalorieBurn: 350,
          exercises: const [],
          difficulty: Difficulty.intermediate,
          scheduledDate: today.subtract(const Duration(days: 5)),
          isCompleted: true,
        ),
        WorkoutModel(
          id: 'mock-w3',
          name: 'Leg Day',
          focus: 'bodybuilding',
          estimatedDurationMinutes: 60,
          estimatedCalorieBurn: 420,
          exercises: const [],
          difficulty: Difficulty.intermediate,
          scheduledDate: today.subtract(const Duration(days: 3)),
          isCompleted: true,
        ),
        WorkoutModel(
          id: 'mock-w4',
          name: 'Core & cardio',
          focus: 'hybrid',
          estimatedDurationMinutes: 40,
          estimatedCalorieBurn: 280,
          exercises: const [],
          difficulty: Difficulty.beginner,
          scheduledDate: today.subtract(const Duration(days: 1)),
          isCompleted: true,
        ),
      ],
    );
  }

  WorkoutSessionState copyWith({
    List<WorkoutModel>? weeklyWorkouts,
    List<WorkoutTemplate>? savedTemplates,
    WorkoutModel? activeWorkout,
    int? currentExerciseIndex,
    int? currentSetIndex,
    int? restTimerSeconds,
    bool? isResting,
    bool? isTimerRunning,
  }) {
    return WorkoutSessionState(
      weeklyWorkouts: weeklyWorkouts ?? this.weeklyWorkouts,
      savedTemplates: savedTemplates ?? this.savedTemplates,
      activeWorkout: activeWorkout ?? this.activeWorkout,
      currentExerciseIndex: currentExerciseIndex ?? this.currentExerciseIndex,
      currentSetIndex: currentSetIndex ?? this.currentSetIndex,
      restTimerSeconds: restTimerSeconds ?? this.restTimerSeconds,
      isResting: isResting ?? this.isResting,
      isTimerRunning: isTimerRunning ?? this.isTimerRunning,
    );
  }

  bool get hasActiveWorkout => activeWorkout != null;
  int get totalCaloriesBurned =>
      weeklyWorkouts.where((w) => w.isCompleted).fold(0, (sum, w) => sum + w.estimatedCalorieBurn);
  int get totalActiveMinutes =>
      weeklyWorkouts.where((w) => w.isCompleted).fold(0, (sum, w) => sum + w.estimatedDurationMinutes);
  WorkoutModel? get lastWorkout => weeklyWorkouts.lastOrNull;
}

class WorkoutController extends StateNotifier<WorkoutSessionState> {
  final Ref _ref;
  Timer? _timer;
  DateTime? _workoutStartTime; // tracks actual duration

  WorkoutController(this._ref) : super(WorkoutSessionState.empty()) {
    _loadWorkouts().then((_) => cleanOldWorkouts());
    _loadTemplates();
  }

  Future<void> _loadWorkouts() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      state = WorkoutSessionState(weeklyWorkouts: []);
      return;
    }

    final hive = _ref.read(hiveServiceProvider);

    // 1. Try Hive first (instant)
    final cached = hive.workouts.get('${userId}_weekly');
    if (cached != null) {
      final workouts = (cached['workouts'] as List<dynamic>?)
              ?.map((w) => WorkoutModel.fromJson(w as Map<String, dynamic>))
              .toList() ??
          [];
      state = WorkoutSessionState(weeklyWorkouts: workouts);
    }

    // 2. Sync from Firestore in background
    final firestore = _ref.read(firestoreServiceProvider);
    final snapshot = await firestore.workoutsCol(userId)
        .orderBy('scheduledDate', descending: true)
        .get();

    final workouts = snapshot.docs
        .map((doc) => WorkoutModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();

    state = WorkoutSessionState(weeklyWorkouts: workouts);

    // 3. Update Hive cache
    await hive.workouts.put('${userId}_weekly', {
      'workouts': workouts.map((w) => w.toJson()).toList(),
    });
  }

  /// Start a workout — sets it as the active session.
  /// Returns a warning message if calorie intake is dangerously low, or null.
  String? startWorkout(WorkoutModel workout) {
    _timer?.cancel();
    _workoutStartTime = DateTime.now();
    state = state.copyWith(
      activeWorkout: workout,
      currentExerciseIndex: 0,
      currentSetIndex: 0,
      isResting: false,
      isTimerRunning: false,
      restTimerSeconds: workout.exercises.isNotEmpty
          ? workout.exercises.first.restSeconds
          : 90,
    );

    // Warn if user has barely eaten today
    final nutrition = _ref.read(nutritionControllerProvider);
    final caloriesConsumed = nutrition.caloriesConsumed;
    if (caloriesConsumed < 300) {
      return 'Calorie intake very low today ($caloriesConsumed kcal). Consider eating before intense workout.';
    }
    return null;
  }

  void logSet() {
    final workout = state.activeWorkout;
    if (workout == null) return;

    final exercises = List<ExerciseModel>.from(workout.exercises);
    final exercise = exercises[state.currentExerciseIndex];
    final sets = List<SetModel>.from(exercise.sets);

    if (state.currentSetIndex < sets.length) {
      sets[state.currentSetIndex] =
          sets[state.currentSetIndex].copyWith(isCompleted: true, completedReps: sets[state.currentSetIndex].targetReps);
      exercises[state.currentExerciseIndex] =
          exercise.copyWith(sets: sets);

      final updatedWorkout = workout.copyWith(exercises: exercises);
      state = state.copyWith(
        activeWorkout: updatedWorkout,
        isResting: true,
        restTimerSeconds: exercise.restSeconds,
        isTimerRunning: true,
      );
      _startTimer();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.restTimerSeconds <= 1) {
        timer.cancel();
        state = state.copyWith(
          isResting: false,
          isTimerRunning: false,
          restTimerSeconds: 90,
        );
      } else {
        state = state.copyWith(restTimerSeconds: state.restTimerSeconds - 1);
      }
    });
  }

  void skipRest() {
    _timer?.cancel();
    state = state.copyWith(
      isResting: false,
      isTimerRunning: false,
      restTimerSeconds: 90,
    );
  }

  void stopWorkout() {
    _timer?.cancel();
    _workoutStartTime = null;
    state = state.copyWith(
      activeWorkout: null,
      isResting: false,
      isTimerRunning: false,
    );
  }

  /// Marks the active workout as completed, calculates calorie burn via MET,
  /// persists the session to Firestore, and notifies [DailyStatsNotifier].
  Future<void> completeWorkout() async {
    final workout = state.activeWorkout;
    if (workout == null) return;

    // Actual duration (fallback to estimated if tracking lost)
    final actualMinutes = _workoutStartTime != null
        ? DateTime.now().difference(_workoutStartTime!).inMinutes
        : workout.estimatedDurationMinutes;

    // Read user for body weight and training focus
    final user = _ref.read(authControllerProvider).valueOrNull;
    final weightKg = user?.biometrics.weightKg ?? 75.0;
    final focus = user?.trainingProfile.focus ??
        (workout.focus == 'calisthenics'
            ? TrainingFocus.calisthenics
            : TrainingFocus.bodybuilding);

    final caloriesBurned = MetCalculator.calculate(
      focus: focus,
      weightKg: weightKg,
      durationMinutes: actualMinutes.clamp(1, 300),
      difficulty: workout.difficulty,
    );

    final completed = workout.copyWith(
      isCompleted: true,
      estimatedCalorieBurn: caloriesBurned,
      estimatedDurationMinutes: actualMinutes,
    );

    // Save to local state + Hive + Firestore (without triggering DailyStats
    // calorie addition — that happens via onWorkoutCompleted below)
    final userId = _ref.read(currentUserIdProvider);
    if (userId != null) {
      final firestore = _ref.read(firestoreServiceProvider);
      final hive = _ref.read(hiveServiceProvider);

      state = state.copyWith(
        weeklyWorkouts: [...state.weeklyWorkouts, completed],
      );

      await hive.workouts.put('${userId}_weekly', {
        'workouts': state.weeklyWorkouts.map((w) => w.toJson()).toList(),
      });

      firestore.workoutsCol(userId).doc(completed.id).set(completed.toJson());
    }

    // Notify central coordinator (single calorie burn path)
    await _ref
        .read(dailyStatsNotifierProvider.notifier)
        .onWorkoutCompleted(
          workout: completed,
          caloriesBurned: caloriesBurned,
        );

    // Clear active session
    stopWorkout();
  }

  void addWorkout(WorkoutModel workout) {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final firestore = _ref.read(firestoreServiceProvider);
    final hive = _ref.read(hiveServiceProvider);

    // 1. Update local state
    state = state.copyWith(
      weeklyWorkouts: [...state.weeklyWorkouts, workout],
    );

    // 2. Write to Hive immediately (offline-first)
    hive.workouts.put('${userId}_weekly', {
      'workouts': state.weeklyWorkouts.map((w) => w.toJson()).toList(),
    });

    // 3. Sync to Firestore (fire-and-forget)
    firestore.workoutsCol(userId).doc(workout.id).set(workout.toJson());

    // 4. Notify DailyStats so calorie balance updates in real-time
    final user = _ref.read(authControllerProvider).valueOrNull;
    final weightKg = user?.biometrics.weightKg ?? 75;
    final focus = user?.trainingProfile.focus ?? TrainingFocus.hybrid;
    final caloriesBurned = MetCalculator.calculate(
      focus: focus,
      weightKg: weightKg,
      durationMinutes: workout.estimatedDurationMinutes,
      difficulty: workout.difficulty,
    );
    _ref.read(dailyStatsNotifierProvider.notifier).onWorkoutAdded(
      workout: workout,
      caloriesBurned: caloriesBurned,
    );
  }

  Future<void> deleteWorkout(String workoutId) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    // Find the workout before deleting to get its calorie data
    final workout = state.weeklyWorkouts.firstWhere(
      (w) => w.id == workoutId,
      orElse: () => WorkoutModel(
        id: '',
        name: '',
        exercises: [],
        scheduledDate: DateTime.now(),
        difficulty: Difficulty.beginner,
        focus: 'hybrid',
      ),
    );

    final firestore = _ref.read(firestoreServiceProvider);
    final hive = _ref.read(hiveServiceProvider);

    // Remove from local state
    final updatedWorkouts = state.weeklyWorkouts.where((w) => w.id != workoutId).toList();
    state = state.copyWith(weeklyWorkouts: updatedWorkouts);

    // Update Hive
    await hive.workouts.put('${userId}_weekly', {
      'workouts': updatedWorkouts.map((w) => w.toJson()).toList(),
    });

    // Delete from Firestore
    await firestore.workoutsCol(userId).doc(workoutId).delete();

    // Update DailyStats — subtract calories and active minutes
    if (workout.id.isNotEmpty && workout.isCompleted) {
      final user = _ref.read(authControllerProvider).valueOrNull;
      final weightKg = user?.biometrics.weightKg ?? 75;
      final focus = user?.trainingProfile.focus ?? TrainingFocus.hybrid;
      final caloriesBurned = workout.estimatedCalorieBurn > 0
          ? workout.estimatedCalorieBurn
          : MetCalculator.calculate(
              focus: focus,
              weightKg: weightKg,
              durationMinutes: workout.estimatedDurationMinutes,
              difficulty: workout.difficulty,
            );

      _ref.read(dailyStatsNotifierProvider.notifier).onWorkoutDeleted(
        caloriesBurned: caloriesBurned,
        durationMinutes: workout.estimatedDurationMinutes,
      );
    }
  }

  Future<void> addRoutineWorkouts({
    required WorkoutModel baseWorkout,
    required List<int> selectedDays,
  }) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final now = DateTime.now();
    final firestore = _ref.read(firestoreServiceProvider);
    final newWorkouts = <WorkoutModel>[];

    for (int i = 1; i <= 7; i++) {
      final date = now.add(Duration(days: i));
      if (selectedDays.contains(date.weekday)) {
        final scheduledWorkout = baseWorkout.copyWith(
          id: 'routine_${DateTime.now().millisecondsSinceEpoch}_$i',
          scheduledDate: DateTime(date.year, date.month, date.day, 9, 0),
          isCompleted: false,
        );
        await firestore.workoutsCol(userId).doc(scheduledWorkout.id).set(scheduledWorkout.toJson());
        newWorkouts.add(scheduledWorkout);
      }
    }

    state = state.copyWith(
      weeklyWorkouts: [...state.weeklyWorkouts, ...newWorkouts],
    );
  }

  Future<void> cleanOldWorkouts() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
    final firestore = _ref.read(firestoreServiceProvider);

    final snapshot = await firestore.workoutsCol(userId)
        .where('scheduledDate', isLessThan: thirtyDaysAgo.toIso8601String())
        .get();

    for (final doc in snapshot.docs) {
      await doc.reference.delete();
    }

    state = state.copyWith(
      weeklyWorkouts: state.weeklyWorkouts.where((w) {
        if (w.scheduledDate == null) return true;
        return w.scheduledDate!.isAfter(thirtyDaysAgo);
      }).toList(),
    );
  }

  Future<void> saveTemplate(WorkoutTemplate template) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final firestore = _ref.read(firestoreServiceProvider);
    await firestore.workoutTemplatesCol(userId).doc(template.id).set(template.toJson());

    state = state.copyWith(
      savedTemplates: [...state.savedTemplates, template],
    );
  }

  Future<void> deleteTemplate(String templateId) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final firestore = _ref.read(firestoreServiceProvider);
    await firestore.workoutTemplatesCol(userId).doc(templateId).delete();

    state = state.copyWith(
      savedTemplates: state.savedTemplates.where((t) => t.id != templateId).toList(),
    );
  }

  Future<void> _loadTemplates() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final firestore = _ref.read(firestoreServiceProvider);
    final snapshot = await firestore.workoutTemplatesCol(userId).get();

    final templates = snapshot.docs
        .map((doc) => WorkoutTemplate.fromJson(doc.data() as Map<String, dynamic>))
        .toList();

    state = state.copyWith(savedTemplates: templates);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final workoutControllerProvider =
    StateNotifierProvider<WorkoutController, WorkoutSessionState>((ref) {
  return WorkoutController(ref);
});
