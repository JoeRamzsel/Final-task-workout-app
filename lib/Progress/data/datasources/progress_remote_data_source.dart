import '../models/progress_record_model.dart';
import '../models/performance_summary_model.dart';

abstract class ProgressRemoteDataSource {
  Future<List<ProgressRecordModel>> getProgressHistory(String userId);
  Future<PerformanceSummaryModel> calculatePerformanceSummary(String userId);
  Future<void> resetProgress(String userId);
}
