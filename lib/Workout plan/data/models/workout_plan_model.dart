import '../../domain/entities/workout_plan_entity.dart';
import 'workout_exercise_model.dart';

class WorkoutPlanModel extends WorkoutPlanEntity {
  const WorkoutPlanModel({
    required super.id,
    required super.title,
    required super.createdBy,
    required super.exercises,
  });

  factory WorkoutPlanModel.fromJson(Map<String, dynamic> json) {
    return WorkoutPlanModel(
      id: json['id'],
      title: json['title'],
      createdBy: json['createdBy'],
      exercises: (json['exercises'] as List)
          .map((e) => WorkoutExerciseModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'createdBy': createdBy,
      'exercises': exercises
          .map((exercise) => (exercise as WorkoutExerciseModel).toJson())
          .toList(),
    };
  }
}
