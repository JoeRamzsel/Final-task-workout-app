import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';

class ProgressStatsScreen extends ConsumerWidget {
  const ProgressStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(progressTrackingNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Your Stats")),
      body: stats.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Total Workouts: ${stats.totalWorkouts}",
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 12),
                  Text("Total Weight Lifted: ${stats.totalWeight} kg",
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 12),
                  Text("Current Streak: ${stats.streak} days",
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),
                  const Text("Progress Chart (MVP Placeholder)",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Container(
                    height: 120,
                    width: double.infinity,
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: const Text("Chart Coming Soon"),
                  ),
                ],
              ),
            ),
    );
  }
}
