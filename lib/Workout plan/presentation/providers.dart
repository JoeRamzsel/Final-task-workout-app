import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../data/datasources/workout_plan_remote_data_source.dart';
import '../data/datasources/workout_plan_remote_data_source_impl.dart';
import '../data/repositories/workout_plan_repository_impl.dart';
import '../domain/usecases/create_workout_plan.dart';
import '../domain/usecases/get_workout_plans.dart';
import '../domain/usecases/update_workout_plan.dart';
import '../domain/usecases/delete_workout_plan.dart';
import './state/workout_planning_notifier.dart';
import './state/workout_planning_state.dart';
import '../domain/repositories/workout_plan_repository.dart';


// --- Data Source Provider ---
final workoutPlanRemoteDataSourceProvider = Provider<WorkoutPlanRemoteDataSource>((ref) {
  return WorkoutPlanRemoteDataSourceImpl(
    firebaseAuth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );
});

// --- Repository Provider ---
final workoutPlanRepositoryProvider = Provider<WorkoutPlanRepository>((ref) {
  return WorkoutPlanRepositoryImpl(ref.read(workoutPlanRemoteDataSourceProvider));
});

// --- Use Cases Providers ---
final createWorkoutPlanUCProvider = Provider((ref) {
  return CreateWorkoutPlan(ref.read(workoutPlanRepositoryProvider));
});

final getWorkoutPlansUCProvider = Provider((ref) {
  return GetWorkoutPlans(ref.read(workoutPlanRepositoryProvider));
});

final updateWorkoutPlanUCProvider = Provider((ref) {
  return UpdateWorkoutPlan(ref.read(workoutPlanRepositoryProvider));
});

final deleteWorkoutPlanUCProvider = Provider((ref) {
  return DeleteWorkoutPlan(ref.read(workoutPlanRepositoryProvider));
});

// --- State Notifier Provider ---
final workoutPlanningNotifierProvider = StateNotifierProvider<WorkoutPlanningNotifier, WorkoutPlanningState>((ref) {
  return WorkoutPlanningNotifier(
    createWorkoutPlan: ref.read(createWorkoutPlanUCProvider),
    getWorkoutPlans: ref.read(getWorkoutPlansUCProvider),
    updateWorkoutPlan: ref.read(updateWorkoutPlanUCProvider),
    deleteWorkoutPlan: ref.read(deleteWorkoutPlanUCProvider),
  );
});
