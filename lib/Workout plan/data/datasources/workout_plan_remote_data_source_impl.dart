import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/workout_plan_model.dart';
import 'workout_plan_remote_data_source.dart';

class WorkoutPlanRemoteDataSourceImpl implements WorkoutPlanRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  WorkoutPlanRemoteDataSourceImpl({
    required this.firestore,
    required this.firebaseAuth,
  });

  @override
  Future<void> createPlan(WorkoutPlanModel plan) async {
    await firestore.collection('workoutPlans').doc(plan.id).set(plan.toJson());
  }

  @override
  Future<List<WorkoutPlanModel>> getPlans() async {
    final snapshot = await firestore.collection('workoutPlans').get();
    return snapshot.docs
        .map((doc) => WorkoutPlanModel.fromJson(doc.data()))
        .toList();
  }

  @override
  Future<void> updatePlan(WorkoutPlanModel plan) async {
    await firestore.collection('workoutPlans').doc(plan.id).update(plan.toJson());
  }

  @override
  Future<void> deletePlan(String planId) async {
    await firestore.collection('workoutPlans').doc(planId).delete();
  }
}


  @override
  Future<void> createPlan(WorkoutPlanModel plan) async {
    var firestore = FirebaseFirestore.instance;
    await firestore.collection('workoutPlans').doc(plan.id).set(plan.toJson());
  }

  @override
  Future<List<WorkoutPlanModel>> getPlans() async {
    var firestore = FirebaseFirestore.instance;
    final snapshot = await firestore.collection('workoutPlans').get();
    return snapshot.docs
        .map((doc) => WorkoutPlanModel.fromJson(doc.data()))
        .toList();
  }

  @override
  Future<void> updatePlan(WorkoutPlanModel plan) async {
    var firestore = FirebaseFirestore.instance;
    await firestore.collection('workoutPlans').doc(plan.id).update(plan.toJson());
  }

  @override
  Future<void> deletePlan(String planId) async {
    var firestore = FirebaseFirestore.instance;
    await firestore.collection('workoutPlans').doc(planId).delete();
  }

