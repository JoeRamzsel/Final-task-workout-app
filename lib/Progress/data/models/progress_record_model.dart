import '../../domain/entities/progress_record.dart';

class ProgressRecordModel extends ProgressRecord {
  const ProgressRecordModel({
    required super.id,
    required super.workoutPlanId,
    required super.date,
    required super.totalWeightLifted,
    required super.totalReps,
    required super.totalDuration,
  });

  factory ProgressRecordModel.fromJson(Map<String, dynamic> json) {
    return ProgressRecordModel(
      id: json['id'] as String,
      workoutPlanId: json['workoutPlanId'] as String,
      date: DateTime.parse(json['date'] as String),
      totalWeightLifted: (json['totalWeightLifted'] as num).toDouble(),
      totalReps: json['totalReps'] as int,
      totalDuration: Duration(seconds: json['totalDuration'] as int),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'workoutPlanId': workoutPlanId,
      'date': date.toIso8601String(),
      'totalWeightLifted': totalWeightLifted,
      'totalReps': totalReps,
      'totalDuration': totalDuration.inSeconds,
    };
  }
}
