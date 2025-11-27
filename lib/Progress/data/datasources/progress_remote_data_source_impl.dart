import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/performance_summary_model.dart';
import '../models/progress_record_model.dart';
import 'progress_remote_data_source.dart';

class ProgressRemoteDataSourceImpl implements ProgressRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  ProgressRemoteDataSourceImpl(
    {required this.firestore,
    required this.firebaseAuth,
    });

  @override
  Future<List<ProgressRecordModel>> getProgressHistory(String userId) async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('progress')
        .get();

    return snapshot.docs
        .map((doc) =>
            ProgressRecordModel.fromJson({...doc.data(), 'id': doc.id}))
        .toList();
  }

  @override
  Future<PerformanceSummaryModel> calculatePerformanceSummary(String userId) async {
    final progressRecords = await getProgressHistory(userId);

    if (progressRecords.isEmpty) {
      return const PerformanceSummaryModel(
        totalWeightLifted: 0,
        totalWorkoutsCompleted: 0,
        averageRepsPerWorkout: 0,
        performanceIncreasePercentage: 0,
      );
    }

    final totalWeight = progressRecords.fold<double>(
      0,
      // ignore: avoid_types_as_parameter_names
      (sum, record) => sum + (record.totalWeightLifted)
    );

    final totalReps = progressRecords.fold<int>(
      0,
      // ignore: avoid_types_as_parameter_names
      (sum, record) => sum + record.totalReps,
    );

    final totalWorkouts = progressRecords.length;
    final averageReps = totalReps / totalWorkouts;
    final performanceIncrease = totalWorkouts > 1
    ? (((progressRecords.last.totalWeightLifted -
                progressRecords.first.totalWeightLifted) /
            progressRecords.first.totalWeightLifted) *
        100).toDouble()
    : 0.0;


    return PerformanceSummaryModel(
      totalWeightLifted: totalWeight,
      totalWorkoutsCompleted: totalWorkouts,
      averageRepsPerWorkout: averageReps,
      performanceIncreasePercentage: performanceIncrease,
    );
  }

  @override
  Future<void> resetProgress(String userId) async {
    final progressRef =
        firestore.collection('users').doc(userId).collection('progress');

    final batch = firestore.batch();
    final snapshot = await progressRef.get();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}
