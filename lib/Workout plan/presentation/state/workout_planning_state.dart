import '../../domain/entities/workout_plan_entity.dart';

class WorkoutPlanningState {
  final bool loading;
  final String? error;
  final List<WorkoutPlanEntity> workoutPlans;
  final WorkoutPlanEntity? todaysPlan;

  WorkoutPlanningState({
    this.loading = false,
    this.error,
    this.workoutPlans = const [],
    this.todaysPlan,
  
  });


  WorkoutPlanningState copyWith({
    bool? loading,
    String? error,
    List<WorkoutPlanEntity>? workoutPlans,
    WorkoutPlanEntity? todaysPlan,
  }) {
    return WorkoutPlanningState(
      loading: loading ?? this.loading,
      error: error,
      workoutPlans: workoutPlans ?? this.workoutPlans,
      todaysPlan: todaysPlan ?? this.todaysPlan,
    );
  }
}
