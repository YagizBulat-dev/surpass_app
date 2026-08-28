class WorkoutTemplate {
  final String id;
  final String name;
  final List<WorkoutTemplateExercise> exercises;

  const WorkoutTemplate({
    required this.id,
    required this.name,
    required this.exercises,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'exercises': exercises.map((e) => e.toJson()).toList(),
  };

  factory WorkoutTemplate.fromJson(Map<String, dynamic> json) {
    return WorkoutTemplate(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      exercises: (json['exercises'] as List?)
          ?.map((e) => WorkoutTemplateExercise.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
    );
  }
}

class WorkoutTemplateExercise {
  final String nameKey;
  final int sets;
  final int reps;
  final double weightOrRpe;

  const WorkoutTemplateExercise({
    required this.nameKey,
    required this.sets,
    required this.reps,
    this.weightOrRpe = 0,
  });

  Map<String, dynamic> toJson() => {
    'nameKey': nameKey,
    'sets': sets,
    'reps': reps,
    'weightOrRpe': weightOrRpe,
  };

  factory WorkoutTemplateExercise.fromJson(Map<String, dynamic> json) {
    return WorkoutTemplateExercise(
      nameKey: json['nameKey'] as String? ?? '',
      sets: (json['sets'] as num?)?.toInt() ?? 3,
      reps: (json['reps'] as num?)?.toInt() ?? 10,
      weightOrRpe: (json['weightOrRpe'] as num?)?.toDouble() ?? 0,
    );
  }
}
