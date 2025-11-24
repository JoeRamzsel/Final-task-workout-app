import '../../domain/entities/workout_plan_entity.dart';

class WorkoutPlanningState {
  final bool loading;
  final String? error;
  final List<WorkoutPlanEntity> workoutPlans;

  WorkoutPlanningState({
    this.loading = false,
    this.error,
    this.workoutPlans = const [],
  });

  get todaysPlan => null;

  get plans => null;

  WorkoutPlanningState copyWith({
    bool? loading,
    String? error,
    List<WorkoutPlanEntity>? workoutPlans,
  }) {
    return WorkoutPlanningState(
      loading: loading ?? this.loading,
      error: error,
      workoutPlans: workoutPlans ?? this.workoutPlans,
    );
  }
}
