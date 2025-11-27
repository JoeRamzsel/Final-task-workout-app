import 'package:flutter/foundation.dart';
import 'seed_workouts.dart' show seedWorkouts;
import 'seed_sessions.dart' show seedSessions;

Future<void> main() async {
  if (kDebugMode) {
    print("Starting full seed (users -> workouts -> sessions)...");
  }
  await seedUsers();
  await seedWorkouts();
  await seedSessions();
  if (kDebugMode) {
    print("Full seed complete.");
  }
}

Future<void> seedUsers() async {
}
