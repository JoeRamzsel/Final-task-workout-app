import '../models/workout_session_model.dart';
import '../models/workout_exercise_model.dart';
import '../models/workout_log_model.dart';

abstract class WorkoutTrackingRemoteDataSource {
  Future<WorkoutSessionModel> startSession(
      String userId, List<WorkoutExerciseModel> exercises);

  Future<WorkoutSessionModel> logExercise(
      String sessionId, String exerciseId, WorkoutLogModel log);

  Future<WorkoutSessionModel> completeSession(String sessionId);

  Future<List<WorkoutSessionModel>> getWorkoutHistory(String userId);
}
