import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workout_app/Workout%20plan/presentation/providers.dart';

import '../providers.dart';

class StartWorkoutScreen extends ConsumerStatefulWidget {
  final String planId;

  const StartWorkoutScreen({super.key, required this.planId});

  @override
  ConsumerState createState() => _StartWorkoutScreenState();
}

class _StartWorkoutScreenState extends ConsumerState<StartWorkoutScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(workoutTrackingNotifierProvider.notifier).startSession(widget.planId);
  }

  @override
  Widget build(BuildContext context) {
    final trackingState = ref.watch(workoutTrackingNotifierProvider);
    final planningState = ref.watch(workoutPlanningNotifierProvider);

    final plan = planningState.plans.firstWhere((p) => p.id == widget.planId);

    return Scaffold(
      appBar: AppBar(title: Text("Workout: ${plan.name}")),
      body: trackingState.activeSession == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final exercise in plan.exercises)
                  Card(
                    child: ListTile(
                      title: Text(exercise.name),
                      subtitle: Text("${exercise.sets} sets"),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        context.go('/workout/log-set/${exercise.id}');
                      },
                    ),
                  ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () async {
                    await ref
                        .read(workoutTrackingNotifierProvider.notifier)
                        .endSession();
                    if (context.mounted) {
                      context.go('/workout/summary');
                    }
                  },
                  child: const Text("Finish Workout"),
                ),
              ],
            ),
    );
  }
}
