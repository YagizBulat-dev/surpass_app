import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';
import 'achievement_model.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

const _uuid = Uuid();

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String username,
    required String displayName,
    String? avatarUrl,
    required BiometricModel biometrics,
    required TrainingProfileModel trainingProfile,
    @Default([]) List<String> targetSkills,
    @Default([]) List<String> supplements,
    required DateTime createdAt,
    @Default(0) int streakDays,
    @Default(1) int level,
    @Default(0) int totalWorkouts,
    @Default(0) int aiChatCount,
    @Default([]) List<AchievementModel> achievements,
    @Default(false) bool isProfileCompleted,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  factory UserModel.create({
    required String email,
    required String username,
    required String displayName,
    required BiometricModel biometrics,
    required TrainingProfileModel trainingProfile,
  }) => UserModel(
    id: _uuid.v4(),
    email: email,
    username: username,
    displayName: displayName,
    biometrics: biometrics,
    trainingProfile: trainingProfile,
    createdAt: DateTime.now(),
    achievements: DefaultAchievements.initial,
  );
}

@freezed
class BiometricModel with _$BiometricModel {
  const factory BiometricModel({
    required double heightCm,
    required double weightKg,
    required int age,
    required Gender gender,
    double? bodyFatPercentage,
    double? muscleMassKg,
  }) = _BiometricModel;

  factory BiometricModel.fromJson(Map<String, dynamic> json) => _$BiometricModelFromJson(json);
}

enum Gender { male, female, other }

@freezed
class TrainingProfileModel with _$TrainingProfileModel {
  const factory TrainingProfileModel({
    required TrainingFocus focus,
    required int experienceYears,
  }) = _TrainingProfileModel;

  factory TrainingProfileModel.fromJson(Map<String, dynamic> json) => _$TrainingProfileModelFromJson(json);
}

enum TrainingFocus { calisthenics, bodybuilding, hybrid }
