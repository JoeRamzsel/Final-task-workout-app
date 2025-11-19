// lib/scripts/seed_users.dart

import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:workout_app/User%20accounts/domain/entities/user_entity.dart';

import 'package:workout_app/firebase_options.dart';
import 'package:workout_app/User%20accounts/data/datasources/user_remote_data_source_impl.dart';

void main() async {
  print("Starting Firebase initialization...");

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print("Firebase initialized!");

  final ds = UserRemoteDataSourceImpl(
    firestore: FirebaseFirestore.instance,
    firebaseAuth: FirebaseAuth.instance,
  );

  print("Seeding Users...");

  try {
    // Admin
    await ds.signUp(
      email: "admin@fitapp.com",
      password: "password123",
      role: UserRole.admin,
    );
    print("Admin created.");

    // Trainer
    await ds.signUp(
      email: "trainer@fitapp.com",
      password: "password123",
      role: UserRole.trainer,
    );
    print("Trainer created.");

    // Client
    await ds.signUp(
      email: "client1@fitapp.com",
      password: "password123",
      role: UserRole.client,
    );
    print("Client One created.");

    print("User seeding complete!");
  } catch (e) {
    print("Error seeding users: $e");
  }
}
