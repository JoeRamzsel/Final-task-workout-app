// lib/features/progress_tracking/presentation/providers/progress_tracking_providers.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../data/datasources/progress_remote_data_source.dart';
import '../data/datasources/progress_remote_data_source_impl.dart';
import '../data/repositories/progress_repository_impl.dart';
import '../domain/usecases/calculate_performance_summary.dart';
import '../domain/usecases/get_progress_history.dart';
import '../domain/usecases/reset_progress.dart';
import './state/progress_tracking_notifier.dart';
import './state/progress_tracking_state.dart';


/// 🔹 Data Source Provider
final progressRemoteDataSourceProvider =
    Provider<ProgressRemoteDataSource>((ref) {
  return ProgressRemoteDataSourceImpl(
    firebaseAuth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );
});


/// 🔹 Repository Provider
final progressRepositoryProvider =
    Provider<ProgressRepositoryImpl>((ref) {
  final ds = ref.read(progressRemoteDataSourceProvider);
  return ProgressRepositoryImpl(ds);
});


/// 🔹 Use Case Providers
final getProgressHistoryProvider = Provider(
  (ref) => GetProgressHistory(
    ref.read(progressRepositoryProvider),
  ),
);

final calculatePerformanceSummaryProvider = Provider(
  (ref) => CalculatePerformanceSummary(
    ref.read(progressRepositoryProvider),
  ),
);

final resetProgressProvider = Provider(
  (ref) => ResetProgress(
    ref.read(progressRepositoryProvider),
  ),
);


/// 🔹 StateNotifier Provider
final progressTrackingNotifierProvider = StateNotifierProvider<
    ProgressTrackingNotifier, ProgressTrackingState>((ref) {
  return ProgressTrackingNotifier(
    getProgressHistoryUseCase: ref.read(getProgressHistoryProvider),
    calculatePerformanceSummaryUseCase: ref.read(calculatePerformanceSummaryProvider),
    resetProgressUseCase: ref.read(resetProgressProvider),
  );
});
