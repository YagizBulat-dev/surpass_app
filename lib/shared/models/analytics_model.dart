import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_model.freezed.dart';
part 'analytics_model.g.dart';

@freezed
class BodyAnalyticsModel with _$BodyAnalyticsModel {
  const factory BodyAnalyticsModel({
    @Default(0) double currentWeightKg,
    @Default(0) double weightChangeKg,
    @Default(0) double bodyFatPercentage,
    @Default(0) double bodyFatChange,
    @Default(0) double muscleMassKg,
    @Default(0) double muscleMassChange,
    @Default(0) double chestCm,
    @Default(0) double waistCm,
    @Default([]) List<WeightDataPoint> weightHistory,
    String? beforePhotoUrl,
    String? afterPhotoUrl,
  }) = _BodyAnalyticsModel;

  factory BodyAnalyticsModel.fromJson(Map<String, dynamic> json) => _$BodyAnalyticsModelFromJson(json);
}

@freezed
class WeightDataPoint with _$WeightDataPoint {
  const factory WeightDataPoint({
    required DateTime date,
    required double weightKg,
  }) = _WeightDataPoint;

  factory WeightDataPoint.fromJson(Map<String, dynamic> json) => _$WeightDataPointFromJson(json);
}

@freezed
class WeeklyAnalyticsModel with _$WeeklyAnalyticsModel {
  const factory WeeklyAnalyticsModel({
    @Default([]) List<DailyAnalyticsPoint> caloriesBurned,
    @Default([]) List<DailyAnalyticsPoint> activeMinutes,
    @Default([]) List<DailyAnalyticsPoint> workoutCount,
  }) = _WeeklyAnalyticsModel;

  factory WeeklyAnalyticsModel.fromJson(Map<String, dynamic> json) => _$WeeklyAnalyticsModelFromJson(json);
}

@freezed
class DailyAnalyticsPoint with _$DailyAnalyticsPoint {
  const factory DailyAnalyticsPoint({
    required DateTime date,
    @Default(0) double value,
  }) = _DailyAnalyticsPoint;

  factory DailyAnalyticsPoint.fromJson(Map<String, dynamic> json) => _$DailyAnalyticsPointFromJson(json);
}
