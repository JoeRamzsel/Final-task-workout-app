// lib/features/workout_tracking/presentation/state/workout_tracking_notifier.dart
import 'package:flutter_riverpod/legacy.dart';
import 'package:workout_app/Workout%20tracking/domain/entities/workout_exercise.dart';
import 'package:workout_app/Workout%20tracking/domain/entities/workout_log.dart';

import '../../domain/usecases/start_workout_session.dart';
import '../../domain/usecases/complete_workout_session.dart';
import '../../domain/usecases/log_exercise.dart';
import '../../domain/usecases/get_workout_history.dart';

import './workout_tracking_state.dart';

class WorkoutTrackingNotifier extends StateNotifier<WorkoutTrackingState> {
  final StartWorkoutSession startWorkoutSession;
  final CompleteWorkoutSession completeWorkoutSession;
  final LogExercise logExercise;
  final GetWorkoutHistory getWorkoutHistory;

  WorkoutTrackingNotifier({
    required this.startWorkoutSession,
    required this.completeWorkoutSession,
    required this.logExercise,
    required this.getWorkoutHistory,
  }) : super(WorkoutTrackingState());  // <-- FIXED

  /// Load completed workout history
  Future<void> loadHistory(String userId) async {

    final result = await getWorkoutHistory(userId);

    result.fold(
      (failure) {
       state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
      },
      (history) {
        state = state.copyWith(
          isLoading: false,
          completedSessions: history,
        );
      },
    );
  }

  /// Start a workout session
  Future<void> startSession(String workoutPlanId) async {
    state = state.copyWith(isLoading: true);

    final result = await startWorkoutSession(
      workoutPlanId,
      DateTime.now() as List<WorkoutExercise>,
    );

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
      },
      (session) {
        state = state.copyWith(
          isLoading: false,
          activeSession: session,
        );
      },
    );
  }

  /// Record a set inside the active workout session
  Future<void> recordSet(Map<String, dynamic> setData) async {
    if (state.activeSession == null) return;

    state = state.copyWith(isLoading: true);

    // Call the use case with positional arguments: sessionId, exerciseId, setData
    final exerciseId = (setData['exerciseId'] is String)
        ? setData['exerciseId'] as String
        : (setData['exerciseId']?.toString() ?? '');

    final result = await logExercise(
      state.activeSession!.sessionId,
      exerciseId,
      setData as WorkoutLog,
    );

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
      },
      (updatedSession) {
        state = state.copyWith(
          isLoading: false,
          activeSession: updatedSession,
        );
      },
    );
  }

  /// Complete the workout session
  Future<void> endSession() async {
    if (state.activeSession == null) return;

    state = state.copyWith(isLoading: true);

    // FIX: Use the correct usecase
    final result = await completeWorkoutSession(
      state.activeSession!.sessionId,
    );

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
      },
      (finishedSession) {
        final updatedHistory = [
          ...state.completedSessions,
          finishedSession,
        ];

        state = state.copyWith(
          isLoading: false,
          activeSession: null,
          completedSessions: updatedHistory,
        );
      },
    );
  }
}
