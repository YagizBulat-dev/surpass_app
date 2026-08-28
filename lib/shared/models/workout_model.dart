import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'workout_model.freezed.dart';
part 'workout_model.g.dart';

const _uuid = Uuid();

@freezed
class WorkoutModel with _$WorkoutModel {
  const factory WorkoutModel({
    required String id,
    required String name,
    required String focus,
    @Default(0) int estimatedDurationMinutes,
    @Default(0) int estimatedCalorieBurn,
    @Default([]) List<ExerciseModel> exercises,
    @Default(Difficulty.intermediate) Difficulty difficulty,
    DateTime? scheduledDate,
    @Default(false) bool isCompleted,
  }) = _WorkoutModel;

  factory WorkoutModel.fromJson(Map<String, dynamic> json) => _$WorkoutModelFromJson(json);

  factory WorkoutModel.create({
    required String name,
    required String focus,
    List<ExerciseModel> exercises = const [],
    Difficulty difficulty = Difficulty.intermediate,
    DateTime? scheduledDate,
  }) => WorkoutModel(
    id: _uuid.v4(),
    name: name,
    focus: focus,
    exercises: exercises,
    difficulty: difficulty,
    scheduledDate: scheduledDate,
  );
}

enum Difficulty { beginner, intermediate, advanced }

@freezed
class ExerciseModel with _$ExerciseModel {
  const factory ExerciseModel({
    required String id,
    required String name,
    @Default([]) List<String> muscleGroups,
    @Default('') String description,
    String? videoUrl,
    String? imageUrl,
    @Default([]) List<SetModel> sets,
    @Default(90) int restSeconds,
    @Default(false) bool isCompleted,
  }) = _ExerciseModel;

  factory ExerciseModel.fromJson(Map<String, dynamic> json) => _$ExerciseModelFromJson(json);

  factory ExerciseModel.create({
    required String name,
    List<String> muscleGroups = const [],
    String description = '',
    List<SetModel> sets = const [],
    int restSeconds = 90,
  }) => ExerciseModel(
    id: _uuid.v4(),
    name: name,
    muscleGroups: muscleGroups,
    description: description,
    sets: sets,
    restSeconds: restSeconds,
  );
}

@freezed
class SetModel with _$SetModel {
  const factory SetModel({
    required int setNumber,
    @Default(0) double weightKg,
    @Default(0) int targetReps,
    @Default(0) int durationSeconds,
    @Default(0) double distanceMeters,
    int? completedReps,
    @Default(false) bool isCompleted,
    @Default(false) bool isWarmup,
  }) = _SetModel;

  factory SetModel.fromJson(Map<String, dynamic> json) => _$SetModelFromJson(json);
}
