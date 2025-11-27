import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:workout_app/firebase_options.dart';

Future<void> main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('Firebase initialized!');
  await seedUsers();
}

Future<void> seedUsers() async {
  final users = [
    {
      'email': 'admin@example.com',
      'password': 'password123',
      'name': 'Admin User',
      'role': 'admin',
    },
    {
      'email': 'trainer@example.com',
      'password': 'password123',
      'name': 'Trainer User',
      'role': 'trainer',
    },
    {
      'email': 'client@example.com',
      'password': 'password123',
      'name': 'Client User',
      'role': 'client',
    },
  ];

  for (final user in users) {
    try {
      // Try creating user
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: user['email']!,
        password: user['password']!,
      );

      print('User created: ${user['email']}');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        print('User already exists: ${user['email']} – skipping.');
      } else {
        print('Error creating user ${user['email']}: $e');
      }
    }
  }

  print('Seeding complete!');
}
