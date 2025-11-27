import 'package:flutter/widgets.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:workout_app/firebase_options.dart';

const adminEmail = "admin@workout.com";
const adminPassword = "Admin123!";

Future<User?> _ensureAdminUser() async {
  final auth = FirebaseAuth.instance;

  try {
    // Try logging in first
    final result = await auth.signInWithEmailAndPassword(
      email: adminEmail,
      password: adminPassword,
    );
    print("Admin logged in successfully.");
    return result.user;
  } on FirebaseAuthException catch (e) {
    if (e.code == "user-not-found") {
      print("Admin user not found. Creating new admin account...");

      // Create the admin account
      final result = await auth.createUserWithEmailAndPassword(
        email: adminEmail,
        password: adminPassword,
      );

      print("Admin user created successfully!");
      return result.user;
    }

    print("Failed to sign in admin: ${e.message}");
    return null;
  }
}

Future<void> seedWorkouts() async {
  WidgetsFlutterBinding.ensureInitialized();

  print("Starting Firebase initialization...");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Firebase initialized.");

  // Ensure admin user exists
  final adminUser = await _ensureAdminUser();
  if (adminUser == null) {
    print("❌ Cannot continue. Admin authentication failed.");
    return;
  }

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

  print("Seeding workouts...");

  for (final entry in workouts.entries) {
    final id = entry.key;
    final data = entry.value;

    await firestore.collection('workouts').doc(id).set({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
      'createdBy': adminUser.uid,
    }, SetOptions(merge: true));

    print("Upserted workout: $id");
  }

  print("Workout seeding complete.");
}

void main() async => await seedWorkouts();
