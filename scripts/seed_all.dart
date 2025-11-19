import 'seed_workouts.dart' show seedWorkouts;
import 'seed_sessions.dart' show seedSessions;

Future<void> main() async {
  print("Starting full seed (users -> workouts -> sessions)...");
  await seedUsers();
  await seedWorkouts();
  await seedSessions();
  print("Full seed complete.");
}

Future<void> seedUsers() async {
}
