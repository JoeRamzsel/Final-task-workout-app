import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/workout_session_model.dart';
import '../models/workout_exercise_model.dart';
import '../models/workout_log_model.dart';
import 'workout_tracking_remote_data_source.dart';


class WorkoutTrackingRemoteDataSourceImpl
    implements WorkoutTrackingRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  WorkoutTrackingRemoteDataSourceImpl({
    required this.firestore,
    required this.firebaseAuth,
  });

  @override
  Future<WorkoutSessionModel> startSession(
      String userId, List<WorkoutExerciseModel> exercises) async {
    final docRef = firestore.collection('workoutSessions').doc();

    final session = WorkoutSessionModel(
      id: docRef.id,
      userId: userId,
      date: DateTime.now(),
      exercises: exercises,
    );

    await docRef.set(session.toJson());
    return session;
  }

  @override
  Future<WorkoutSessionModel> logExercise(
      String sessionId, String exerciseId, WorkoutLogModel log) async {
    final docRef = firestore.collection('workoutSessions').doc(sessionId);
    final snapshot = await docRef.get();

    final data = snapshot.data()!;
    final session = WorkoutSessionModel.fromJson(data);

    final updatedExercises = session.exercises.map((ex) {
  if (ex.exerciseId == exerciseId) {
    return WorkoutExerciseModel(
      exerciseId: ex.exerciseId,
      name: ex.name,
      sets: ex.sets,
      reps: ex.reps,
      weight: ex.weight,
      logs: List<WorkoutLogModel>.from(
        ex.logs.map((l) => WorkoutLogModel(
          setNumber: l.setNumber,
          actualReps: l.actualReps,
          actualWeight: l.actualWeight,
        )),
      )..add(log),
    );
  } else {
    return WorkoutExerciseModel(
      exerciseId: ex.exerciseId,
      name: ex.name,
      sets: ex.sets,
      reps: ex.reps,
      weight: ex.weight,
      logs: ex.logs
          .map((l) => WorkoutLogModel(
                setNumber: l.setNumber,
                actualReps: l.actualReps,
                actualWeight: l.actualWeight,
              ))
          .toList(),
    );
  }
}).toList();

final updatedSession = WorkoutSessionModel(
  id: session.id,
  userId: session.userId,
  date: session.date,
  exercises: updatedExercises,
  isCompleted: session.isCompleted,
);


    await docRef.update(updatedSession.toJson());
    return updatedSession;
  }

  @override
  Future<WorkoutSessionModel> completeSession(String sessionId) async {
    final docRef = firestore.collection('workoutSessions').doc(sessionId);
    await docRef.update({'isCompleted': true});

    final snapshot = await docRef.get();
    return WorkoutSessionModel.fromJson(snapshot.data()!);
  }

  @override
  Future<List<WorkoutSessionModel>> getWorkoutHistory(String userId) async {
    final query = await firestore
        .collection('workoutSessions')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .get();

    return query.docs
        .map((doc) => WorkoutSessionModel.fromJson(doc.data()))
        .toList();
  }
}
