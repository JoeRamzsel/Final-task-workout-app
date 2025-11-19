import '../../domain/entities/workout_plan_entity.dart';

class WorkoutExerciseModel extends WorkoutExercise {
  const WorkoutExerciseModel({
    required super.name,
    required super.sets,
    required super.reps,
    super.weight,
    super.restSeconds,
  });

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseModel(
      name: json['name'],
      sets: json['sets'],
      reps: json['reps'],
      weight: (json['weight'] != null) ? (json['weight'] as num).toDouble() : null,
      restSeconds: json['restSeconds'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'sets': sets,
      'reps': reps,
      'weight': weight,
      'restSeconds': restSeconds,
    };
  }
}
