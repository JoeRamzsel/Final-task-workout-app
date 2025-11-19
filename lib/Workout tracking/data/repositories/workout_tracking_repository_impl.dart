import 'package:dartz/dartz.dart';
import '../../domain/entities/workout_exercise.dart';
import '../../domain/entities/workout_log.dart';
import '../../domain/entities/workout_session.dart';
import '../../domain/repositories/workout_tracking_repository.dart';
import '../../../core/error/failure.dart';
import '../datasources/workout_tracking_remote_data_source.dart';
import '../models/workout_exercise_model.dart';
import '../models/workout_log_model.dart';

class WorkoutTrackingRepositoryImpl implements WorkoutTrackingRepository {
  final WorkoutTrackingRemoteDataSource remoteDataSource;

  WorkoutTrackingRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, WorkoutSession>> startSession(
      String userId, List<WorkoutExercise> exercises) async {
    try {
      final models = exercises
          .map((e) => WorkoutExerciseModel(
                exerciseId: e.exerciseId,
                name: e.name,
                sets: e.sets,
                reps: e.reps,
                weight: e.weight,
              ))
          .toList();

      final session = await remoteDataSource.startSession(userId, models);
      return Right(session);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, WorkoutSession>> logExercise(
      String sessionId, String exerciseId, WorkoutLog log) async {
    try {
      final logModel = WorkoutLogModel(
        setNumber: log.setNumber,
        actualReps: log.actualReps,
        actualWeight: log.actualWeight,
      );

      final session =
          await remoteDataSource.logExercise(sessionId, exerciseId, logModel);
      return Right(session);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, WorkoutSession>> completeSession(
      String sessionId) async {
    try {
      final session = await remoteDataSource.completeSession(sessionId);
      return Right(session);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WorkoutSession>>> getWorkoutHistory(
      String userId) async {
    try {
      final sessions = await remoteDataSource.getWorkoutHistory(userId);
      return Right(sessions);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
