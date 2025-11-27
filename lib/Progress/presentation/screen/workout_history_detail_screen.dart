import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';

class WorkoutHistoryDetailScreen extends ConsumerWidget {
  final String workoutId;

  const WorkoutHistoryDetailScreen({
    super.key,
    required this.workoutId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(progressTrackingNotifierProvider);
    final details = (state as dynamic).getWorkoutDetails(workoutId);

    return Scaffold(
      appBar: AppBar(title: const Text("Workout Details")),
      body: details == null
          ? const Center(child: Text("Workout not found"))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(details.name,
                    style:
                        const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                ...details.exercises.map((ex) => Card(
                      child: ListTile(
                        title: Text(ex.name),
                        subtitle: Text(
                            "${ex.sets.length} sets • ${ex.sets.map((s) => "${s.reps} reps @ ${s.weight}kg").join(", ")}"),
                      ),
                    )),
              ],
            ),
    );
  }
}
