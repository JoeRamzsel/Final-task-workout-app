import '../../domain/entities/workout_exercise.dart';
import 'workout_log_model.dart';

class WorkoutExerciseModel extends WorkoutExercise {
  const WorkoutExerciseModel({
    required super.exerciseId,
    required super.name,
    required super.sets,
    required super.reps,
    super.weight,
    List<WorkoutLogModel> super.logs = const [],
  });

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseModel(
      exerciseId: json['exerciseId'],
      name: json['name'],
      sets: json['sets'],
      reps: json['reps'],
      weight: (json['weight'] as num?)?.toDouble(),
      logs: (json['logs'] as List<dynamic>? ?? [])
          .map((e) => WorkoutLogModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exerciseId': exerciseId,
      'name': name,
      'sets': sets,
      'reps': reps,
      'weight': weight,
      'logs': logs.map((e) => (e as WorkoutLogModel).toJson()).toList(),
    };
  }
}
