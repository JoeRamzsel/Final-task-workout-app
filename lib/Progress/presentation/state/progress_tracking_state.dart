// lib/features/progress_tracking/presentation/state/progress_tracking_state.dart

import 'package:equatable/equatable.dart';
import '../../domain/entities/performance_summary.dart';
import '../../domain/entities/progress_record.dart';

class ProgressTrackingState extends Equatable {
  final bool isLoading;
  final PerformanceSummary? summary;
  final List<ProgressRecord> history;
  final String? errorMessage;
  final int totalWorkouts;
  final int totalWeight;
  final int streak;

  const ProgressTrackingState({
    this.isLoading = false,
    this.summary,
    this.history = const [],
    this.errorMessage,
    this.totalWorkouts = 0,
    this.totalWeight = 0,
    this.streak = 0,

  });

  ProgressTrackingState copyWith({
    bool? isLoading,
    PerformanceSummary? summary,
    List<ProgressRecord>? history,
    String? errorMessage,
    int? totalWorkouts,
    int? totalWeight,
    int? streak,
  }) {
    return ProgressTrackingState(
      isLoading: isLoading ?? this.isLoading,
      summary: summary ?? this.summary,
      history: history ?? this.history,
      errorMessage: errorMessage,
      totalWorkouts: totalWorkouts ?? this.totalWorkouts,
      totalWeight: totalWeight ?? this.totalWeight,
      streak: streak ?? this.streak,
    );
  }

  @override
  List<Object?> get props => [isLoading, summary, history, errorMessage, totalWorkouts, totalWeight, streak];

}
