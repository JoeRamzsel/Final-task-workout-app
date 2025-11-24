// lib/features/workout_tracking/presentation/providers/workout_tracking_providers.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/legacy.dart';

// Data Source
import '../data/datasources/workout_tracking_remote_data_source.dart';
import '../data/datasources/workout_tracking_remote_data_source_impl.dart';

// Repository
import '../data/repositories/workout_tracking_repository_impl.dart';
import '../domain/repositories/workout_tracking_repository.dart';

// Use Cases
import '../domain/usecases/start_workout_session.dart';
import '../domain/usecases/complete_workout_session.dart';
import '../domain/usecases/log_exercise.dart';
import '../domain/usecases/get_workout_history.dart';

// Notifier + State
import './state/workout_tracking_notifier.dart';
import './state/workout_tracking_state.dart';


// 🔹 DATA SOURCE PROVIDER
final workoutTrackingDataSourceProvider =
    Provider<WorkoutTrackingRemoteDataSource>((ref) {
  return WorkoutTrackingRemoteDataSourceImpl(
    firebaseAuth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );
});


// 🔹 REPOSITORY PROVIDER
final workoutTrackingRepositoryProvider =
    Provider<WorkoutTrackingRepository>((ref) {
  return WorkoutTrackingRepositoryImpl(
    ref.read(workoutTrackingDataSourceProvider),
  );
});


// 🔹 USE CASE PROVIDERS
final startWorkoutSessionProvider = Provider(
  (ref) => StartWorkoutSession(
    ref.read(workoutTrackingRepositoryProvider),
  ),
);

final completeWorkoutSessionProvider = Provider(
  (ref) => CompleteWorkoutSession(
    ref.read(workoutTrackingRepositoryProvider),
  ),
);

final logExerciseProvider = Provider(
  (ref) => LogExercise(
    ref.read(workoutTrackingRepositoryProvider),
  ),
);

final getWorkoutHistoryProvider = Provider(
  (ref) => GetWorkoutHistory(
    ref.read(workoutTrackingRepositoryProvider),
  ),
);


// 🔹 STATE NOTIFIER PROVIDER
final workoutTrackingNotifierProvider =
    StateNotifierProvider<WorkoutTrackingNotifier, WorkoutTrackingState>((ref) {
  return WorkoutTrackingNotifier(
    startWorkoutSession: ref.read(startWorkoutSessionProvider),
    completeWorkoutSession: ref.read(completeWorkoutSessionProvider),
    logExercise: ref.read(logExerciseProvider),
    getWorkoutHistory: ref.read(getWorkoutHistoryProvider),
  );
});
