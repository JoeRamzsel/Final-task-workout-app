import '../models/workout_plan_model.dart';

abstract class WorkoutPlanRemoteDataSource {
  Future<void> createPlan(WorkoutPlanModel plan);
  Future<List<WorkoutPlanModel>> getPlans();
  Future<void> updatePlan(WorkoutPlanModel plan);
  Future<void> deletePlan(String planId);
}
