import '../../domain/entities/workout_log.dart';

class WorkoutLogModel extends WorkoutLog {
  const WorkoutLogModel({
    required super.setNumber,
    required super.actualReps,
    super.actualWeight,
  });

  factory WorkoutLogModel.fromJson(Map<String, dynamic> json) {
    return WorkoutLogModel(
      setNumber: json['setNumber'],
      actualReps: json['actualReps'],
      actualWeight: (json['actualWeight'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'setNumber': setNumber,
      'actualReps': actualReps,
      'actualWeight': actualWeight,
    };
  }
}
