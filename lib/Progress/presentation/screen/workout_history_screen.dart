import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers.dart';

class WorkoutHistoryScreen extends ConsumerWidget {
  const WorkoutHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyState = ref.watch(progressTrackingNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Workout History")),
      body: historyState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: historyState.history.length,
              itemBuilder: (ctx, i) {
                final workout = historyState.history[i];
                return ListTile(
                  title: Text(workout.date as String),
                  subtitle: Text(workout.date.toString()),
                  onTap: () => context.go('/progress/history/${workout.id}'),
                );
              },
            ),
    );
  }
}
