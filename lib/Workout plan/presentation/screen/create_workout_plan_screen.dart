import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/workout_plan_entity.dart';

class CreateWorkoutPlanScreen extends ConsumerStatefulWidget {
  const CreateWorkoutPlanScreen({super.key});

  @override
  ConsumerState<CreateWorkoutPlanScreen> createState() => _CreateWorkoutPlanScreenState();
}

class _CreateWorkoutPlanScreenState extends ConsumerState<CreateWorkoutPlanScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  final List<Map<String, dynamic>> _exercises = [];

  void _addExercise() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _AddExerciseSheet(),
    );

    if (result != null) {
      setState(() => _exercises.add(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(workoutPlanningNotifierProvider.notifier);
    final state = ref.watch(workoutPlanningNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Workout Plan'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurpleAccent, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: FormBuilder(
            key: _formKey,
            child: Column(
              children: [
                FormBuilderTextField(
                  name: 'name',
                  decoration: InputDecoration(
                    labelText: 'Workout Plan Name',
                    filled: true,
                    fillColor: const Color.fromARGB(255, 19, 18, 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: FormBuilderValidators.required(),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _addExercise,
                  icon: const Icon(Icons.fitness_center),
                  label: const Text('Add Exercise'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _exercises.isEmpty
                      ? const Center(
                          child: Text(
                            'No exercises added yet',
                            style: TextStyle(color: Colors.black54),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _exercises.length,
                          itemBuilder: (context, i) {
                            final e = _exercises[i];
                            return Card(
                              elevation: 3,
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                title: Text(e['name']),
                                subtitle: Text(
                                  '${e['sets']} x ${e['reps']} @ ${e['weight'] ?? '-'} kg\nRest: ${e['rest'] ?? '-'} sec',
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () => setState(() => _exercises.removeAt(i)),
                                ),
                              ),
                            );
                          },
                        ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: state.loading
                        ? null
                        : () async {
                            if (_formKey.currentState?.saveAndValidate() ?? false) {
                              final data = _formKey.currentState!.value;

                              // Convert exercises map to WorkoutExercise
                              final exercises = _exercises.map((e) {
                                return WorkoutExercise(
                                  name: e['name'],
                                  sets: e['sets'],
                                  reps: e['reps'],
                                  weight: e['weight'],
                                  restSeconds: e['rest'],
                                );
                              }).toList();

                              // Create WorkoutPlanEntity
                              final plan = WorkoutPlanEntity(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                title: data['name'],
                                createdBy: 'currentUserId', // replace with actual user
                                exercises: exercises,
                              );

                              await notifier.addWorkoutPlan(plan as Map<String, dynamic>);

                              if (ref.read(workoutPlanningNotifierProvider).error == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Workout Plan Saved!')),
                                );
                                context.go('/workouts');
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(ref.read(workoutPlanningNotifierProvider).error!),
                                  ),
                                );
                              }
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.greenAccent[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: state.loading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Color.fromARGB(255, 20, 20, 20),
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Save Workout Plan',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddExerciseSheet extends StatefulWidget {
  const _AddExerciseSheet();

  @override
  State<_AddExerciseSheet> createState() => _AddExerciseSheetState();
}

class _AddExerciseSheetState extends State<_AddExerciseSheet> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 32, 31, 31),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FormBuilderTextField(
                name: 'name',
                decoration: const InputDecoration(labelText: 'Exercise Name'),
                validator: FormBuilderValidators.required(),
              ),
              FormBuilderTextField(
                name: 'sets',
                decoration: const InputDecoration(labelText: 'Sets'),
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(),
                  FormBuilderValidators.integer(),
                ]),
                keyboardType: TextInputType.number,
              ),
              FormBuilderTextField(
                name: 'reps',
                decoration: const InputDecoration(labelText: 'Reps'),
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(),
                  FormBuilderValidators.integer(),
                ]),
                keyboardType: TextInputType.number,
              ),
              FormBuilderTextField(
                name: 'weight',
                decoration: const InputDecoration(labelText: 'Weight (kg) - optional'),
                keyboardType: TextInputType.number,
              ),
              FormBuilderTextField(
                name: 'rest',
                decoration: const InputDecoration(labelText: 'Rest (seconds) - optional'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState?.saveAndValidate() ?? false) {
                    final val = _formKey.currentState!.value;
                    Navigator.of(context).pop({
                      'name': val['name'],
                      'sets': int.parse(val['sets']),
                      'reps': int.parse(val['reps']),
                      'weight': val['weight'] != null ? double.tryParse(val['weight']) : null,
                      'rest': val['rest'] != null ? int.tryParse(val['rest']) : null,
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                ),
                child: const Text('Add Exercise'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
