import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProgressMenuScreen extends StatelessWidget {
  const ProgressMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Progress Tracking")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => context.push('/progress/history'),
              child: const Text("Workout History"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.push('/progress/stats'),
              child: const Text("Performance Stats"),
            ),
          ],
        ),
      ),
    );
  }
}
