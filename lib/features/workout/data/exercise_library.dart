import 'package:flutter/material.dart';
import '../../../shared/models/user_model.dart';

enum ExerciseType { strength, duration, distance }

class ExerciseLibraryItem {
  final String nameKey;
  final List<String> muscleGroupKeys;
  final String description;
  final int defaultSets;
  final int defaultReps;
  final int defaultRestSeconds;
  final List<TrainingFocus> focuses;
  final ExerciseType type;

  const ExerciseLibraryItem({
    required this.nameKey,
    required this.muscleGroupKeys,
    this.description = '',
    this.defaultSets = 3,
    this.defaultReps = 10,
    this.defaultRestSeconds = 90,
    this.focuses = const [],
    this.type = ExerciseType.strength,
  });

  String localizedName(Locale locale) => _exerciseNameMap[nameKey]?[locale.languageCode] ?? nameKey;
  List<String> localizedMuscleGroups(Locale locale) =>
      muscleGroupKeys.map((k) => _muscleGroupMap[k]?[locale.languageCode] ?? k).toList();
}

const Map<String, Map<String, String>> _exerciseNameMap = {
  'pushUp': {'en': 'Push-up', 'tr': 'Şınav'},
  'pullUp': {'en': 'Pull-up', 'tr': 'Barfiks'},
  'dip': {'en': 'Dip', 'tr': 'Dip'},
  'bodyweightSquat': {'en': 'Bodyweight Squat', 'tr': 'Serbest Ağırlık Squat'},
  'lunge': {'en': 'Lunge', 'tr': 'Öne Adım'},
  'plank': {'en': 'Plank', 'tr': 'Plank'},
  'burpee': {'en': 'Burpee', 'tr': 'Burpee'},
  'pikePushUp': {'en': 'Pike Push-up', 'tr': 'Pike Şınav'},
  'pistolSquat': {'en': 'Pistol Squat', 'tr': 'Tabanca Squat'},
  'muscleUp': {'en': 'Muscle-up', 'tr': 'Muscle-up'},
  'mountainClimber': {'en': 'Mountain Climber', 'tr': 'Dağ Tırmanıcısı'},
  'gluteBridge': {'en': 'Glute Bridge', 'tr': 'Kalça Köprüsü'},
  'benchPress': {'en': 'Bench Press', 'tr': 'Bench Press'},
  'deadlift': {'en': 'Deadlift', 'tr': 'Deadlift'},
  'barbellSquat': {'en': 'Barbell Squat', 'tr': 'Barbell Squat'},
  'overheadPress': {'en': 'Overhead Press', 'tr': 'Overhead Press'},
  'barbellRow': {'en': 'Barbell Row', 'tr': 'Barbell Row'},
  'latPulldown': {'en': 'Lat Pulldown', 'tr': 'Lat Pulldown'},
  'legPress': {'en': 'Leg Press', 'tr': 'Leg Press'},
  'bicepCurl': {'en': 'Bicep Curl', 'tr': 'Bicep Curl'},
  'tricepExtension': {'en': 'Tricep Extension', 'tr': 'Triceps Extension'},
  'lateralRaise': {'en': 'Lateral Raise', 'tr': 'Lateral Raise'},
  'legCurl': {'en': 'Leg Curl', 'tr': 'Leg Curl'},
  'calfRaise': {'en': 'Calf Raise', 'tr': 'Calf Raise'},
  'inclineDumbbellPress': {'en': 'Incline Dumbbell Press', 'tr': 'İncline Dumbbell Press'},
  'cableFly': {'en': 'Cable Fly', 'tr': 'Cable Fly'},
  'facePull': {'en': 'Face Pull', 'tr': 'Face Pull'},
  'kettlebellSwing': {'en': 'Kettlebell Swing', 'tr': 'Kettlebell Swing'},
  'thruster': {'en': 'Thruster', 'tr': 'Thruster'},
  'boxJump': {'en': 'Box Jump', 'tr': 'Box Jump'},
  'wallBall': {'en': 'Wall Ball', 'tr': 'Wall Ball'},
  'rowing': {'en': 'Rowing', 'tr': 'Kürek'},
  'turkishGetUp': {'en': 'Turkish Get-up', 'tr': 'Türk Kalkışı'},
  'bearCrawl': {'en': 'Bear Crawl', 'tr': 'Ayı Yürüyüşü'},
  'farmerWalk': {'en': 'Farmer Walk', 'tr': 'Farmer Walk'},
  'cleanAndJerk': {'en': 'Clean and Jerk', 'tr': 'Clean and Jerk'},
  'devilPress': {'en': 'Devil Press', 'tr': 'Devil Press'},
};

const Map<String, Map<String, String>> _muscleGroupMap = {
  'chest': {'en': 'Chest', 'tr': 'Göğüs'},
  'back': {'en': 'Back', 'tr': 'Sırt'},
  'shoulders': {'en': 'Shoulders', 'tr': 'Omuz'},
  'biceps': {'en': 'Biceps', 'tr': 'Biceps'},
  'triceps': {'en': 'Triceps', 'tr': 'Triseps'},
  'quadriceps': {'en': 'Quadriceps', 'tr': 'Ön Bacak'},
  'hamstrings': {'en': 'Hamstrings', 'tr': 'Arka Bacak'},
  'glutes': {'en': 'Glutes', 'tr': 'Kalça'},
  'core': {'en': 'Core', 'tr': 'Karın'},
  'calves': {'en': 'Calves', 'tr': 'Baldır'},
  'forearms': {'en': 'Forearms', 'tr': 'Ön Kol'},
  'legs': {'en': 'Legs', 'tr': 'Bacaklar'},
  'fullBody': {'en': 'Full Body', 'tr': 'Tüm Vücut'},
};

const List<ExerciseLibraryItem> exerciseLibrary = [
  // ─── CALISTHENICS ───
  ExerciseLibraryItem(
    nameKey: 'pushUp',
    muscleGroupKeys: ['chest', 'triceps', 'shoulders'],
    description: 'Start in plank position, lower chest to floor, push back up.',
    defaultSets: 3,
    defaultReps: 15,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'pullUp',
    muscleGroupKeys: ['back', 'biceps'],
    description: 'Hang from bar, pull chin over bar, lower with control.',
    defaultSets: 3,
    defaultReps: 8,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'dip',
    muscleGroupKeys: ['chest', 'triceps', 'shoulders'],
    description: 'Lower body between parallel bars, push back up.',
    defaultSets: 3,
    defaultReps: 12,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'bodyweightSquat',
    muscleGroupKeys: ['quadriceps', 'glutes', 'hamstrings'],
    description: 'Feet shoulder width apart, squat down, stand back up.',
    defaultSets: 3,
    defaultReps: 20,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'lunge',
    muscleGroupKeys: ['quadriceps', 'glutes', 'hamstrings'],
    description: 'Step forward, lower back knee toward ground, push back.',
    defaultSets: 3,
    defaultReps: 12,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'plank',
    muscleGroupKeys: ['core', 'shoulders'],
    description: 'Hold push up position on forearms, keep body straight.',
    defaultSets: 3,
    defaultReps: 60,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
    type: ExerciseType.duration,
  ),
  ExerciseLibraryItem(
    nameKey: 'burpee',
    muscleGroupKeys: ['fullBody'],
    description: 'Squat, jump back to plank, push up, jump forward, jump up.',
    defaultSets: 3,
    defaultReps: 10,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'pikePushUp',
    muscleGroupKeys: ['shoulders', 'triceps'],
    description: 'Inverted V position, lower head toward ground, push back up.',
    defaultSets: 3,
    defaultReps: 10,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'pistolSquat',
    muscleGroupKeys: ['quadriceps', 'glutes', 'core'],
    description: 'Single leg squat with other leg extended forward.',
    defaultSets: 3,
    defaultReps: 6,
    focuses: [TrainingFocus.calisthenics],
  ),
  ExerciseLibraryItem(
    nameKey: 'muscleUp',
    muscleGroupKeys: ['back', 'chest', 'triceps'],
    description: 'Pull up and transition over the bar into a dip.',
    defaultSets: 3,
    defaultReps: 5,
    focuses: [TrainingFocus.calisthenics],
  ),
  ExerciseLibraryItem(
    nameKey: 'mountainClimber',
    muscleGroupKeys: ['core', 'shoulders'],
    description: 'In plank position, drive knees to chest alternately.',
    defaultSets: 3,
    defaultReps: 20,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'gluteBridge',
    muscleGroupKeys: ['glutes', 'hamstrings'],
    description: 'Lie on back, feet flat, push hips up, squeeze glutes.',
    defaultSets: 3,
    defaultReps: 15,
    focuses: [TrainingFocus.calisthenics, TrainingFocus.hybrid],
  ),

  // ─── BODYBUILDING ───
  ExerciseLibraryItem(
    nameKey: 'benchPress',
    muscleGroupKeys: ['chest', 'triceps', 'shoulders'],
    description: 'Lie on bench, lower bar to chest, press up.',
    defaultSets: 4,
    defaultReps: 8,
    focuses: [TrainingFocus.bodybuilding, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'deadlift',
    muscleGroupKeys: ['back', 'hamstrings', 'glutes'],
    description: 'Hinge at hips, grip bar, lift by extending hips and knees.',
    defaultSets: 4,
    defaultReps: 6,
    focuses: [TrainingFocus.bodybuilding, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'barbellSquat',
    muscleGroupKeys: ['quadriceps', 'glutes', 'hamstrings'],
    description: 'Bar on shoulders, squat down below parallel, stand up.',
    defaultSets: 4,
    defaultReps: 8,
    focuses: [TrainingFocus.bodybuilding, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'overheadPress',
    muscleGroupKeys: ['shoulders', 'triceps'],
    description: 'Press barbell from shoulders to overhead, lock out elbows.',
    defaultSets: 4,
    defaultReps: 8,
    focuses: [TrainingFocus.bodybuilding, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'barbellRow',
    muscleGroupKeys: ['back', 'biceps'],
    description: 'Hinge forward, pull barbell to lower chest, squeeze back.',
    defaultSets: 4,
    defaultReps: 8,
    focuses: [TrainingFocus.bodybuilding, TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'latPulldown',
    muscleGroupKeys: ['back', 'biceps'],
    description: 'Pull bar down to upper chest, control the negative.',
    defaultSets: 3,
    defaultReps: 12,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'legPress',
    muscleGroupKeys: ['quadriceps', 'glutes'],
    description: 'Push sled away with feet, lower with control.',
    defaultSets: 4,
    defaultReps: 10,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'bicepCurl',
    muscleGroupKeys: ['biceps'],
    description: 'Curl weight up, squeeze biceps, lower slowly.',
    defaultSets: 3,
    defaultReps: 12,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'tricepExtension',
    muscleGroupKeys: ['triceps'],
    description: 'Extend weight overhead, lower behind head, extend back up.',
    defaultSets: 3,
    defaultReps: 12,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'lateralRaise',
    muscleGroupKeys: ['shoulders'],
    description: 'Raise arms out to sides until parallel with floor.',
    defaultSets: 3,
    defaultReps: 15,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'legCurl',
    muscleGroupKeys: ['hamstrings'],
    description: 'Curl weight toward glutes, lower with control.',
    defaultSets: 3,
    defaultReps: 12,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'calfRaise',
    muscleGroupKeys: ['calves'],
    description: 'Rise up on toes, lower slowly.',
    defaultSets: 3,
    defaultReps: 15,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'inclineDumbbellPress',
    muscleGroupKeys: ['chest', 'shoulders'],
    description: 'On inclined bench, press dumbbells up, lower to chest.',
    defaultSets: 4,
    defaultReps: 10,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'cableFly',
    muscleGroupKeys: ['chest'],
    description: 'Arms out wide, bring hands together in front of chest.',
    defaultSets: 3,
    defaultReps: 12,
    focuses: [TrainingFocus.bodybuilding],
  ),
  ExerciseLibraryItem(
    nameKey: 'facePull',
    muscleGroupKeys: ['shoulders', 'back'],
    description: 'Pull rope to face, elbows high, squeeze rear delts.',
    defaultSets: 3,
    defaultReps: 15,
    focuses: [TrainingFocus.bodybuilding, TrainingFocus.hybrid],
  ),

  // ─── HYBRID / CROSSFIT ───
  ExerciseLibraryItem(
    nameKey: 'kettlebellSwing',
    muscleGroupKeys: ['glutes', 'hamstrings', 'core'],
    description: 'Hinge at hips, swing kettlebell to eye level.',
    defaultSets: 3,
    defaultReps: 15,
    focuses: [TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'thruster',
    muscleGroupKeys: ['quadriceps', 'shoulders', 'core'],
    description: 'Front squat into overhead press in one fluid motion.',
    defaultSets: 3,
    defaultReps: 10,
    focuses: [TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'boxJump',
    muscleGroupKeys: ['quadriceps', 'glutes', 'calves'],
    description: 'Jump onto box, stand tall, step back down.',
    defaultSets: 3,
    defaultReps: 10,
    focuses: [TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'wallBall',
    muscleGroupKeys: ['quadriceps', 'shoulders'],
    description: 'Squat and throw medicine ball to target, catch and repeat.',
    defaultSets: 3,
    defaultReps: 15,
    focuses: [TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'rowing',
    muscleGroupKeys: ['back', 'legs', 'core'],
    description: 'Push with legs, pull handle to chest, return slowly.',
    defaultSets: 1,
    defaultReps: 500,
    focuses: [TrainingFocus.hybrid],
    type: ExerciseType.distance,
  ),
  ExerciseLibraryItem(
    nameKey: 'turkishGetUp',
    muscleGroupKeys: ['shoulders', 'core', 'glutes'],
    description: 'Rise from floor to standing while holding weight overhead.',
    defaultSets: 3,
    defaultReps: 5,
    focuses: [TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'bearCrawl',
    muscleGroupKeys: ['core', 'shoulders', 'quadriceps'],
    description: 'Crawl forward on hands and toes, keep hips low.',
    defaultSets: 3,
    defaultReps: 20,
    focuses: [TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'farmerWalk',
    muscleGroupKeys: ['forearms', 'core', 'shoulders'],
    description: 'Hold heavy weights at sides, walk forward with posture.',
    defaultSets: 3,
    defaultReps: 40,
    focuses: [TrainingFocus.hybrid],
    type: ExerciseType.distance,
  ),
  ExerciseLibraryItem(
    nameKey: 'cleanAndJerk',
    muscleGroupKeys: ['fullBody'],
    description: 'Pull bar from floor to shoulders, then press overhead.',
    defaultSets: 5,
    defaultReps: 3,
    focuses: [TrainingFocus.hybrid],
  ),
  ExerciseLibraryItem(
    nameKey: 'devilPress',
    muscleGroupKeys: ['fullBody'],
    description: 'Burpee with dumbbells, swing them overhead at the top.',
    defaultSets: 3,
    defaultReps: 10,
    focuses: [TrainingFocus.hybrid],
  ),
];

List<ExerciseLibraryItem> getExercisesForFocus(TrainingFocus focus) {
  return exerciseLibrary.where((e) => e.focuses.contains(focus)).toList();
}

List<ExerciseLibraryItem> searchExercises(String query, Locale locale, [TrainingFocus? focus]) {
  final list = focus != null ? getExercisesForFocus(focus) : exerciseLibrary;
  if (query.isEmpty) return list;
  final q = query.toLowerCase();
  return list.where((e) {
    final name = e.localizedName(locale).toLowerCase();
    final muscles = e.localizedMuscleGroups(locale).map((m) => m.toLowerCase());
    return name.contains(q) || muscles.any((m) => m.contains(q));
  }).toList();
}
