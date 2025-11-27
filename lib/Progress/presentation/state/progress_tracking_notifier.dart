// lib/features/progress_tracking/presentation/state/progress_tracking_notifier.dart

import 'package:flutter_riverpod/legacy.dart';
import '../../domain/usecases/get_progress_history.dart';
import '../../domain/usecases/calculate_performance_summary.dart';
import '../../domain/usecases/reset_progress.dart';
import './progress_tracking_state.dart';

class ProgressTrackingNotifier extends StateNotifier<ProgressTrackingState> {
  final CalculatePerformanceSummary calculatePerformanceSummaryUseCase;
  final GetProgressHistory getProgressHistoryUseCase;
  final ResetProgress resetProgressUseCase;

  ProgressTrackingNotifier({
    required this.calculatePerformanceSummaryUseCase,
    required this.getProgressHistoryUseCase,
    required this.resetProgressUseCase,
  }) : super(const ProgressTrackingState());

  /// Load everything needed for progress dashboard
  Future<void> loadProgress(String userId) async {
    state = state.copyWith(isLoading: true);

    // Fetch summary
    final summaryResult = await calculatePerformanceSummaryUseCase(userId);

    summaryResult.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
      },
      (summary) {
        state = state.copyWith(summary: summary);
      },
    );

    // Fetch workout history
    final historyResult = await getProgressHistoryUseCase(userId);

    historyResult.fold(
      (failure) {
        state = state.copyWith(
          errorMessage: failure.message,
        );
      },
      (history) {
        state = state.copyWith(history: history);
      },
    );

    // Fetch trends (charts)
    final trendsResult = await resetProgressUseCase(userId);

    trendsResult.fold(
      (failure) {
        state = state.copyWith(
          errorMessage: failure.message,
          isLoading: false,
        );
      },
      (trends) {
        state = state.copyWith(
          isLoading: false,
        );
      },
    );
  }
}
