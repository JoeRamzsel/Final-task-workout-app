import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers.dart';

class ViewWorkoutPlanScreen extends ConsumerWidget {
  final String planId;
  const ViewWorkoutPlanScreen({super.key, required this.planId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(workoutPlanningNotifierProvider);
    final plan = state.workoutPlans.where((p) => p.id == planId).isNotEmpty
        ? state.workoutPlans.firstWhere((p) => p.id == planId)
        : null;

    if (plan == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Plan Not Found')),
        body: const Center(child: Text('Workout plan not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(plan.name ?? 'Workout Plan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.go('/workouts/$planId/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (c) => AlertDialog(
                  title: const Text('Delete Plan'),
                  content: const Text('Are you sure you want to delete this plan?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
                    TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Delete')),
                  ],
                ),
              );

              if (confirmed == true) {
                await ref.read(workoutPlanningNotifierProvider.notifier).removeWorkoutPlan(planId);
               ('/workouts');
              }
            },
          ),
        ],
      ),
      body: ListView(
        prototypeItem: Text(plan.name ?? '', style: Theme.of(context).textTheme.headlineSmall),
        padding: const EdgeInsets.all(12),
        children: [
          const SizedBox(height: 12),
          ...((plan.exercises).map((e) => Card(
                child: ListTile(
                  title: Text(e.name),
                  subtitle: Text('${e.sets} x ${e.reps}  •  weight: ${e.weight ?? '-'}'),
                ),
              ))),
        ],
      ),
    );
  }
}
