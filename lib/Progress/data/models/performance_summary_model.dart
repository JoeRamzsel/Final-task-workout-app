import '../../domain/entities/performance_summary.dart';

class PerformanceSummaryModel extends PerformanceSummary {
  const PerformanceSummaryModel({
    required super.totalWeightLifted,
    required super.totalWorkoutsCompleted,
    required super.averageRepsPerWorkout,
    required super.performanceIncreasePercentage,
  });

  factory PerformanceSummaryModel.fromJson(Map<String, dynamic> json) {
    return PerformanceSummaryModel(
      totalWeightLifted: (json['totalWeightLifted'] as num).toDouble(),
      totalWorkoutsCompleted: json['totalWorkoutsCompleted'] as int,
      averageRepsPerWorkout: (json['averageRepsPerWorkout'] as num).toDouble(),
      performanceIncreasePercentage:
          (json['performanceIncreasePercentage'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalWeightLifted': totalWeightLifted,
      'totalWorkoutsCompleted': totalWorkoutsCompleted,
      'averageRepsPerWorkout': averageRepsPerWorkout,
      'performanceIncreasePercentage': performanceIncreasePercentage,
    };
  }
}
