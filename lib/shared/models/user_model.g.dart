// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      displayName: json['displayName'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      biometrics:
          BiometricModel.fromJson(json['biometrics'] as Map<String, dynamic>),
      trainingProfile: TrainingProfileModel.fromJson(
          json['trainingProfile'] as Map<String, dynamic>),
      targetSkills: (json['targetSkills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      supplements: (json['supplements'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      createdAt: DateTime.parse(json['createdAt'] as String),
      streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      level: (json['level'] as num?)?.toInt() ?? 1,
      totalWorkouts: (json['totalWorkouts'] as num?)?.toInt() ?? 0,
      aiChatCount: (json['aiChatCount'] as num?)?.toInt() ?? 0,
      achievements: (json['achievements'] as List<dynamic>?)
              ?.map((e) => AchievementModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isProfileCompleted: json['isProfileCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'displayName': instance.displayName,
      'avatarUrl': instance.avatarUrl,
      'biometrics': instance.biometrics,
      'trainingProfile': instance.trainingProfile,
      'targetSkills': instance.targetSkills,
      'supplements': instance.supplements,
      'createdAt': instance.createdAt.toIso8601String(),
      'streakDays': instance.streakDays,
      'level': instance.level,
      'totalWorkouts': instance.totalWorkouts,
      'aiChatCount': instance.aiChatCount,
      'achievements': instance.achievements,
      'isProfileCompleted': instance.isProfileCompleted,
    };

_$BiometricModelImpl _$$BiometricModelImplFromJson(Map<String, dynamic> json) =>
    _$BiometricModelImpl(
      heightCm: (json['heightCm'] as num).toDouble(),
      weightKg: (json['weightKg'] as num).toDouble(),
      age: (json['age'] as num).toInt(),
      gender: $enumDecode(_$GenderEnumMap, json['gender']),
      bodyFatPercentage: (json['bodyFatPercentage'] as num?)?.toDouble(),
      muscleMassKg: (json['muscleMassKg'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$BiometricModelImplToJson(
        _$BiometricModelImpl instance) =>
    <String, dynamic>{
      'heightCm': instance.heightCm,
      'weightKg': instance.weightKg,
      'age': instance.age,
      'gender': _$GenderEnumMap[instance.gender]!,
      'bodyFatPercentage': instance.bodyFatPercentage,
      'muscleMassKg': instance.muscleMassKg,
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.other: 'other',
};

_$TrainingProfileModelImpl _$$TrainingProfileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TrainingProfileModelImpl(
      focus: $enumDecode(_$TrainingFocusEnumMap, json['focus']),
      experienceYears: (json['experienceYears'] as num).toInt(),
    );

Map<String, dynamic> _$$TrainingProfileModelImplToJson(
        _$TrainingProfileModelImpl instance) =>
    <String, dynamic>{
      'focus': _$TrainingFocusEnumMap[instance.focus]!,
      'experienceYears': instance.experienceYears,
    };

const _$TrainingFocusEnumMap = {
  TrainingFocus.calisthenics: 'calisthenics',
  TrainingFocus.bodybuilding: 'bodybuilding',
  TrainingFocus.hybrid: 'hybrid',
};
