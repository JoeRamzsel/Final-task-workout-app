import 'package:flutter/widgets.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:workout_app/firebase_options.dart';

Future<void> seedWorkouts() async {
  print("Starting Firebase initialization for workouts...");
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Firebase initialized for workouts.");

  final firestore = FirebaseFirestore.instance;

  final workouts = {
    'workout_1': {
      'title': 'Full Body Beginner',
      'description': 'A gentle full-body introduction',
      'difficulty': 'easy',
      'exercises': [
        {'name': 'Push Ups', 'reps': '8-12', 'sets': 3},
        {'name': 'Bodyweight Squats', 'reps': '12-15', 'sets': 3},
      ],
    },
    'workout_2': {
      'title': 'Upper Body Strength',
      'description': 'Focus on upper body strength',
      'difficulty': 'medium',
      'exercises': [
        {'name': 'Dumbbell Row', 'reps': '8-10', 'sets': 4},
        {'name': 'Overhead Press', 'reps': '6-8', 'sets': 4},
      ],
    },
  };

  for (final entry in workouts.entries) {
    final id = entry.key;
    final data = entry.value;
    await firestore
        .collection('workouts')
        .doc(id)
        .set({...data, 'createdAt': FieldValue.serverTimestamp()}, SetOptions(merge: true));
    print("Upserted workout: $id");
  }

  print("Workout seeding complete.");
}

void main() async => await seedWorkouts();
