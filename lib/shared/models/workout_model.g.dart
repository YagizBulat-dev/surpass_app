// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkoutModelImpl _$$WorkoutModelImplFromJson(Map<String, dynamic> json) =>
    _$WorkoutModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      focus: json['focus'] as String,
      estimatedDurationMinutes:
          (json['estimatedDurationMinutes'] as num?)?.toInt() ?? 0,
      estimatedCalorieBurn:
          (json['estimatedCalorieBurn'] as num?)?.toInt() ?? 0,
      exercises: (json['exercises'] as List<dynamic>?)
              ?.map((e) => ExerciseModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      difficulty:
          $enumDecodeNullable(_$DifficultyEnumMap, json['difficulty']) ??
              Difficulty.intermediate,
      scheduledDate: json['scheduledDate'] == null
          ? null
          : DateTime.parse(json['scheduledDate'] as String),
      isCompleted: json['isCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$WorkoutModelImplToJson(_$WorkoutModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'focus': instance.focus,
      'estimatedDurationMinutes': instance.estimatedDurationMinutes,
      'estimatedCalorieBurn': instance.estimatedCalorieBurn,
      'exercises': instance.exercises,
      'difficulty': _$DifficultyEnumMap[instance.difficulty]!,
      'scheduledDate': instance.scheduledDate?.toIso8601String(),
      'isCompleted': instance.isCompleted,
    };

const _$DifficultyEnumMap = {
  Difficulty.beginner: 'beginner',
  Difficulty.intermediate: 'intermediate',
  Difficulty.advanced: 'advanced',
};

_$ExerciseModelImpl _$$ExerciseModelImplFromJson(Map<String, dynamic> json) =>
    _$ExerciseModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      muscleGroups: (json['muscleGroups'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      description: json['description'] as String? ?? '',
      videoUrl: json['videoUrl'] as String?,
      imageUrl: json['imageUrl'] as String?,
      sets: (json['sets'] as List<dynamic>?)
              ?.map((e) => SetModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      restSeconds: (json['restSeconds'] as num?)?.toInt() ?? 90,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$ExerciseModelImplToJson(_$ExerciseModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'muscleGroups': instance.muscleGroups,
      'description': instance.description,
      'videoUrl': instance.videoUrl,
      'imageUrl': instance.imageUrl,
      'sets': instance.sets,
      'restSeconds': instance.restSeconds,
      'isCompleted': instance.isCompleted,
    };

_$SetModelImpl _$$SetModelImplFromJson(Map<String, dynamic> json) =>
    _$SetModelImpl(
      setNumber: (json['setNumber'] as num).toInt(),
      weightKg: (json['weightKg'] as num?)?.toDouble() ?? 0,
      targetReps: (json['targetReps'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      distanceMeters: (json['distanceMeters'] as num?)?.toDouble() ?? 0,
      completedReps: (json['completedReps'] as num?)?.toInt(),
      isCompleted: json['isCompleted'] as bool? ?? false,
      isWarmup: json['isWarmup'] as bool? ?? false,
    );

Map<String, dynamic> _$$SetModelImplToJson(_$SetModelImpl instance) =>
    <String, dynamic>{
      'setNumber': instance.setNumber,
      'weightKg': instance.weightKg,
      'targetReps': instance.targetReps,
      'durationSeconds': instance.durationSeconds,
      'distanceMeters': instance.distanceMeters,
      'completedReps': instance.completedReps,
      'isCompleted': instance.isCompleted,
      'isWarmup': instance.isWarmup,
    };
