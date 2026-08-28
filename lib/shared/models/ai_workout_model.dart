import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_workout_model.freezed.dart';
part 'ai_workout_model.g.dart';

@freezed
class AiWorkoutModel with _$AiWorkoutModel {
  const factory AiWorkoutModel({
    required String workoutTitle,
    required int estimatedDurationMin,
    required List<String> targetMuscles,
    required List<AiExerciseModel> exercises,
  }) = _AiWorkoutModel;

  factory AiWorkoutModel.fromJson(Map<String, dynamic> json) =>
      _$AiWorkoutModelFromJson(json);
}

@freezed
class AiExerciseModel with _$AiExerciseModel {
  const factory AiExerciseModel({
    required String name,
    required int sets,
    required int reps,
    required int restSeconds,
    required String coachingTip,
  }) = _AiExerciseModel;

  factory AiExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$AiExerciseModelFromJson(json);
}
