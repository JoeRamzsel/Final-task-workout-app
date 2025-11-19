import 'package:dartz/dartz.dart';
import '../../../core/error/failure.dart';
import '../../domain/entities/workout_plan_entity.dart';
import '../../domain/repositories/workout_plan_repository.dart';
import '../datasources/workout_plan_remote_data_source.dart';
import '../models/workout_plan_model.dart';

class WorkoutPlanRepositoryImpl implements WorkoutPlanRepository {
  final WorkoutPlanRemoteDataSource remoteDataSource;

  WorkoutPlanRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> createPlan(WorkoutPlanEntity plan) async {
    try {
      final model = WorkoutPlanModel(
        id: plan.id,
        title: plan.title,
        createdBy: plan.createdBy,
        exercises: plan.exercises,
      );
      await remoteDataSource.createPlan(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to create plan: $e'));
    }
  }

  @override
  Future<Either<Failure, List<WorkoutPlanEntity>>> getPlans() async {
    try {
      final plans = await remoteDataSource.getPlans();
      return Right(plans);
    } catch (e) {
      return Left(ServerFailure('Failed to get plans: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> updatePlan(WorkoutPlanEntity plan) async {
    try {
      final model = WorkoutPlanModel(
        id: plan.id,
        title: plan.title,
        createdBy: plan.createdBy,
        exercises: plan.exercises,
      );
      await remoteDataSource.updatePlan(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update plan: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deletePlan(String planId) async {
    try {
      await remoteDataSource.deletePlan(planId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to delete plan: $e'));
    }
  }
}
