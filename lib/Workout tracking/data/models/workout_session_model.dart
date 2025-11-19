import '../../domain/entities/workout_session.dart';
import 'workout_exercise_model.dart';

class WorkoutSessionModel extends WorkoutSession {
  const WorkoutSessionModel({
    required super.id,
    required super.userId,
    required super.date,
    required List<WorkoutExerciseModel> super.exercises,
    super.isCompleted,
  });

  factory WorkoutSessionModel.fromJson(Map<String, dynamic> json) {
    return WorkoutSessionModel(
      id: json['id'],
      userId: json['userId'],
      date: DateTime.parse(json['date']),
      exercises: (json['exercises'] as List<dynamic>)
          .map((e) => WorkoutExerciseModel.fromJson(e))
          .toList(),
      isCompleted: json['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'exercises': exercises
          .map((e) => (e as WorkoutExerciseModel).toJson())
          .toList(),
      'isCompleted': isCompleted,
    };
  }
}
