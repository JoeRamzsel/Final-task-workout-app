import 'package:dartz/dartz.dart';
import '../../../core/error/failure.dart';
import '../../domain/entities/performance_summary.dart';
import '../../domain/entities/progress_record.dart';
import '../../domain/repositories/progress_repository.dart';
import '../datasources/progress_remote_data_source.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  final ProgressRemoteDataSource remoteDataSource;

  ProgressRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<ProgressRecord>>> getProgressHistory(
      String userId) async {
    try {
      final records = await remoteDataSource.getProgressHistory(userId);
      return Right(records);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PerformanceSummary>> calculatePerformanceSummary(
      String userId) async {
    try {
      final summary = await remoteDataSource.calculatePerformanceSummary(userId);
      return Right(summary);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> resetProgress(String userId) async {
    try {
      await remoteDataSource.resetProgress(userId);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
