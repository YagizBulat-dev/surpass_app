import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement_model.freezed.dart';
part 'achievement_model.g.dart';

@freezed
class AchievementModel with _$AchievementModel {
  const factory AchievementModel({
    required String id,
    required String title,
    required String description,
    required String iconName,
    required AchievementTier tier,
    @Default(false) bool isUnlocked,
    DateTime? unlockedAt,
    @Default(0) double progress,
  }) = _AchievementModel;

  factory AchievementModel.fromJson(Map<String, dynamic> json) => _$AchievementModelFromJson(json);
}

enum AchievementTier { bronze, silver, gold, platinum }

class DefaultAchievements {
  static List<AchievementModel> get initial => [
    const AchievementModel(
      id: 'first_workout',
      title: 'First Steps',
      description: 'Complete your first workout',
      iconName: 'fitness_center',
      tier: AchievementTier.bronze,
    ),
    const AchievementModel(
      id: 'streak_3',
      title: '3-Day Streak',
      description: 'Train 3 days in a row',
      iconName: 'local_fire_department',
      tier: AchievementTier.bronze,
    ),
    const AchievementModel(
      id: 'streak_10',
      title: '10-Day Streak',
      description: 'Train 10 days in a row',
      iconName: 'local_fire_department',
      tier: AchievementTier.silver,
    ),
    const AchievementModel(
      id: 'streak_30',
      title: '30-Day Streak',
      description: 'Train 30 days in a row',
      iconName: 'local_fire_department',
      tier: AchievementTier.gold,
    ),
    const AchievementModel(
      id: 'workouts_10',
      title: 'Getting Started',
      description: 'Complete 10 workouts',
      iconName: 'emoji_events',
      tier: AchievementTier.bronze,
    ),
    const AchievementModel(
      id: 'workouts_50',
      title: 'Dedicated',
      description: 'Complete 50 workouts',
      iconName: 'emoji_events',
      tier: AchievementTier.silver,
    ),
    const AchievementModel(
      id: 'workouts_100',
      title: 'Centurion',
      description: 'Complete 100 workouts',
      iconName: 'emoji_events',
      tier: AchievementTier.gold,
    ),
    const AchievementModel(
      id: 'ai_master',
      title: 'AI Master',
      description: 'Use AI Coach 50 times',
      iconName: 'psychology',
      tier: AchievementTier.silver,
    ),
    const AchievementModel(
      id: 'skill_unlock',
      title: 'Skill Hunter',
      description: 'Unlock your first skill',
      iconName: 'military_tech',
      tier: AchievementTier.bronze,
    ),
    const AchievementModel(
      id: 'level_5',
      title: 'Rising Star',
      description: 'Reach Level 5',
      iconName: 'star',
      tier: AchievementTier.bronze,
    ),
    const AchievementModel(
      id: 'level_10',
      title: 'Veteran',
      description: 'Reach Level 10',
      iconName: 'star',
      tier: AchievementTier.silver,
    ),
    const AchievementModel(
      id: 'level_15',
      title: 'Elite',
      description: 'Reach Level 15',
      iconName: 'star',
      tier: AchievementTier.gold,
    ),
  ];
}
