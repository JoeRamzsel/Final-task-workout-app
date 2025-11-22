
import 'package:flutter_riverpod/legacy.dart' show StateNotifier;
import '../../domain/entities/workout_plan_entity.dart';
import '../../domain/usecases/create_workout_plan.dart';
import '../../domain/usecases/get_workout_plans.dart';
import '../../domain/usecases/update_workout_plan.dart';
import '../../domain/usecases/delete_workout_plan.dart';
import 'workout_planning_state.dart';

class WorkoutPlanningNotifier extends StateNotifier<WorkoutPlanningState> {
  final CreateWorkoutPlan createWorkoutPlan;
  final GetWorkoutPlans getWorkoutPlans;
  final UpdateWorkoutPlan updateWorkoutPlan;
  final DeleteWorkoutPlan deleteWorkoutPlan;

  WorkoutPlanningNotifier({
    required this.createWorkoutPlan,
    required this.getWorkoutPlans,
    required this.updateWorkoutPlan,
    required this.deleteWorkoutPlan,
  }) : super(WorkoutPlanningState());

  Future<void> loadWorkoutPlans(String userId) async {
    state = state.copyWith(loading: true, error: null);
    final result = await getWorkoutPlans();
    result.fold(
      (failure) {
        state = state.copyWith(loading: false, error: failure.message);
      },
      (plans) {
        state = state.copyWith(loading: false, workoutPlans: plans);
      },
    );
  }

  Future<void> addWorkoutPlan(Map<String, dynamic> data) async {
    state = state.copyWith(loading: true, error: null);
    final result = await createWorkoutPlan(data as WorkoutPlanEntity);
    result.fold(
      (failure) {
        state = state.copyWith(loading: false, error: failure.message);
      },
      (_) {
        state = state.copyWith(loading: false);
      },
    );
  }

  Future<void> removeWorkoutPlan(String planId) async {}

  Future<void> editWorkoutPlan(String planId, Map<String, dynamic> payload) async {}
}