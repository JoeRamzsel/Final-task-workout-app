import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:workout_app/firebase_options.dart';

Future<String?> _getUserIdByEmail(FirebaseFirestore firestore, String email) async {
  final q = await firestore.collection('users').where('email', isEqualTo: email).limit(1).get();
  if (q.docs.isEmpty) return null;
  return q.docs.first.id;
}

Future<void> seedSessions() async {
  if (kDebugMode) {
    print("Starting Firebase initialization for sessions...");
  }
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  if (kDebugMode) {
    print("Firebase initialized for sessions.");
  }

  final firestore = FirebaseFirestore.instance;

  final trainerEmail = 'trainer@fitapp.com';
  final clientEmail = 'client1@fitapp.com';

  final trainerId = await _getUserIdByEmail(firestore, trainerEmail);
  final clientId = await _getUserIdByEmail(firestore, clientEmail);

  if (trainerId == null || clientId == null) {
    if (kDebugMode) {
      print("Could not find trainer or client user documents. Make sure users are seeded first.");
    }
    return;
  }

  final sessions = {
    'session_1': {
      'trainerId': trainerId,
      'clientId': clientId,
      'workoutId': 'workout_1',
      'scheduledAt': Timestamp.fromDate(DateTime.now().add(Duration(days: 2))),
      'status': 'scheduled',
    },
    'session_2': {
      'trainerId': trainerId,
      'clientId': clientId,
      'workoutId': 'workout_2',
      'scheduledAt': Timestamp.fromDate(DateTime.now().add(Duration(days: 5))),
      'status': 'scheduled',
    },
  };

  for (final entry in sessions.entries) {
    final id = entry.key;
    final data = entry.value;
    await firestore.collection('sessions').doc(id).set(data, SetOptions(merge: true));
    if (kDebugMode) {
      print("Upserted session: $id");
    }
  }

  if (kDebugMode) {
    print("Session seeding complete.");
  }
}

void main() async => await seedSessions();
