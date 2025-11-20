import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class LandingScreen extends StatelessWidget {
const LandingScreen({super.key});


@override
Widget build(BuildContext context) {
          return Scaffold(
            body: Center(
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text('Welcome to FitTrack', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 20),
            ElevatedButton(
            onPressed: () => context.go('/login'),
            child: const Text('Log In'),
            ),
            TextButton(
            onPressed: () => context.go('/signup'),
            child: const Text('Sign Up'),
          ),
        ],
      ),
    ),
  );
 }
}