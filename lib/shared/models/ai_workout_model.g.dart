// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_workout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AiWorkoutModelImpl _$$AiWorkoutModelImplFromJson(Map<String, dynamic> json) =>
    _$AiWorkoutModelImpl(
      workoutTitle: json['workoutTitle'] as String,
      estimatedDurationMin: (json['estimatedDurationMin'] as num).toInt(),
      targetMuscles: (json['targetMuscles'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      exercises: (json['exercises'] as List<dynamic>)
          .map((e) => AiExerciseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AiWorkoutModelImplToJson(
        _$AiWorkoutModelImpl instance) =>
    <String, dynamic>{
      'workoutTitle': instance.workoutTitle,
      'estimatedDurationMin': instance.estimatedDurationMin,
      'targetMuscles': instance.targetMuscles,
      'exercises': instance.exercises,
    };

_$AiExerciseModelImpl _$$AiExerciseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AiExerciseModelImpl(
      name: json['name'] as String,
      sets: (json['sets'] as num).toInt(),
      reps: (json['reps'] as num).toInt(),
      restSeconds: (json['restSeconds'] as num).toInt(),
      coachingTip: json['coachingTip'] as String,
    );

Map<String, dynamic> _$$AiExerciseModelImplToJson(
        _$AiExerciseModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'sets': instance.sets,
      'reps': instance.reps,
      'restSeconds': instance.restSeconds,
      'coachingTip': instance.coachingTip,
    };
