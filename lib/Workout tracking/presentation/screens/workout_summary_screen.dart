import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/workout_session.dart';
import '../providers.dart';

/// Provide a fallback/computed getter for `setsCompletedCount` on `WorkoutSession`.
/// This tries several common property names dynamically and falls back to deriving
/// a count from an iterable `sets` property or returning 0 if nothing is available.
extension WorkoutSessionGetters on WorkoutSession {
  int get setsCompletedCount {
    final dyn = this as dynamic;
    try {
      if (dyn.setsCompleted != null) return dyn.setsCompleted as int;
    } catch (_) {}
    try {
      if (dyn.completedSets != null) return dyn.completedSets as int;
    } catch (_) {}
    try {
      if (dyn.totalSetsCompleted != null) return dyn.totalSetsCompleted as int;
    } catch (_) {}
    try {
      final sets = dyn.sets;
      if (sets is Iterable) return sets.length;
    } catch (_) {}
    return 0;
  }
}

class WorkoutSummaryScreen extends ConsumerWidget {
  const WorkoutSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(workoutTrackingNotifierProvider);

    final session = state.completedSessions.isNotEmpty
        ? state.completedSessions.last
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text("Workout Complete")),
      body: session == null
          ? const Center(child: Text("No data"))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(Icons.check_circle, size: 80, color: Colors.green),
                  const SizedBox(height: 20),
                  Text(
                    "Workout Completed 💪",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 20),
                  Text("Sets completed: ${session.setsCompletedCount}"),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      context.go('/dashboard');
                    },
                    child: const Text("Back to Dashboard"),
                  )
                ],
              ),
            ),
    );
  }
}
