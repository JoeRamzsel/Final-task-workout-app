import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'package:go_router/go_router.dart';

class WorkoutDashboardScreen extends ConsumerWidget {
  const WorkoutDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(workoutPlanningNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Plans'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/workouts/create'),
        label: const Text('Create Plan'),
        icon: const Icon(Icons.add),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.workoutPlans.length,
              itemBuilder: (context, index) {
                final plan = state.workoutPlans[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(plan.name ?? 'Unnamed', style: Theme.of(context).textTheme.titleLarge),
                    subtitle: Text('${plan.exercises.length} exercises'),
                    onTap: () => context.go('/workouts/${plan.id}'),
                  ),
                );
              },
            ),
    );
  }
}