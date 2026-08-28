// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BodyAnalyticsModelImpl _$$BodyAnalyticsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BodyAnalyticsModelImpl(
      currentWeightKg: (json['currentWeightKg'] as num?)?.toDouble() ?? 0,
      weightChangeKg: (json['weightChangeKg'] as num?)?.toDouble() ?? 0,
      bodyFatPercentage: (json['bodyFatPercentage'] as num?)?.toDouble() ?? 0,
      bodyFatChange: (json['bodyFatChange'] as num?)?.toDouble() ?? 0,
      muscleMassKg: (json['muscleMassKg'] as num?)?.toDouble() ?? 0,
      muscleMassChange: (json['muscleMassChange'] as num?)?.toDouble() ?? 0,
      chestCm: (json['chestCm'] as num?)?.toDouble() ?? 0,
      waistCm: (json['waistCm'] as num?)?.toDouble() ?? 0,
      weightHistory: (json['weightHistory'] as List<dynamic>?)
              ?.map((e) => WeightDataPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      beforePhotoUrl: json['beforePhotoUrl'] as String?,
      afterPhotoUrl: json['afterPhotoUrl'] as String?,
    );

Map<String, dynamic> _$$BodyAnalyticsModelImplToJson(
        _$BodyAnalyticsModelImpl instance) =>
    <String, dynamic>{
      'currentWeightKg': instance.currentWeightKg,
      'weightChangeKg': instance.weightChangeKg,
      'bodyFatPercentage': instance.bodyFatPercentage,
      'bodyFatChange': instance.bodyFatChange,
      'muscleMassKg': instance.muscleMassKg,
      'muscleMassChange': instance.muscleMassChange,
      'chestCm': instance.chestCm,
      'waistCm': instance.waistCm,
      'weightHistory': instance.weightHistory,
      'beforePhotoUrl': instance.beforePhotoUrl,
      'afterPhotoUrl': instance.afterPhotoUrl,
    };

_$WeightDataPointImpl _$$WeightDataPointImplFromJson(
        Map<String, dynamic> json) =>
    _$WeightDataPointImpl(
      date: DateTime.parse(json['date'] as String),
      weightKg: (json['weightKg'] as num).toDouble(),
    );

Map<String, dynamic> _$$WeightDataPointImplToJson(
        _$WeightDataPointImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'weightKg': instance.weightKg,
    };

_$WeeklyAnalyticsModelImpl _$$WeeklyAnalyticsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WeeklyAnalyticsModelImpl(
      caloriesBurned: (json['caloriesBurned'] as List<dynamic>?)
              ?.map((e) =>
                  DailyAnalyticsPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      activeMinutes: (json['activeMinutes'] as List<dynamic>?)
              ?.map((e) =>
                  DailyAnalyticsPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workoutCount: (json['workoutCount'] as List<dynamic>?)
              ?.map((e) =>
                  DailyAnalyticsPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WeeklyAnalyticsModelImplToJson(
        _$WeeklyAnalyticsModelImpl instance) =>
    <String, dynamic>{
      'caloriesBurned': instance.caloriesBurned,
      'activeMinutes': instance.activeMinutes,
      'workoutCount': instance.workoutCount,
    };

_$DailyAnalyticsPointImpl _$$DailyAnalyticsPointImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyAnalyticsPointImpl(
      date: DateTime.parse(json['date'] as String),
      value: (json['value'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$DailyAnalyticsPointImplToJson(
        _$DailyAnalyticsPointImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'value': instance.value,
    };
