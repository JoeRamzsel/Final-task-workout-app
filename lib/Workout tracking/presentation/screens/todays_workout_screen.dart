import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../Workout plan/presentation/providers.dart';
import 'package:go_router/go_router.dart';


class TodaysWorkoutScreen extends ConsumerWidget {
  const TodaysWorkoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planningState = ref.watch(workoutPlanningNotifierProvider);

    final todaysPlan = planningState.todaysPlan; // must exist from planning feature

    return Scaffold(
      appBar: AppBar(title: const Text("Today's Workout")),
      body: todaysPlan == null
          ? const Center(child: Text("No workout scheduled today!"))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    todaysPlan as String,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: (todaysPlan).exercises.length,
                      itemBuilder: (context, index) {
                        final ex = (todaysPlan).exercises[index];

                        return Card(
                          child: ListTile(
                            title: Text(ex.name),
                            subtitle: Text(
                              "${ex.sets} sets • ${ex.reps} reps • ${ex.weight} kg",
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      context.go('/workout/start/$todaysPlan');
                    },
                    child: const Text("Start Workout"),
                  )
                ],
              ),
            ),
    );
  }
}
