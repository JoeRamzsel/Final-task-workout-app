import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';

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
      appBar: AppBar(title: const Text('Create Workout Plan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'name',
                decoration: const InputDecoration(labelText: 'Workout Name'),
                validator: FormBuilderValidators.required(),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _addExercise,
                icon: const Icon(Icons.fitness_center),
                label: const Text('Add Exercise'),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _exercises.isEmpty
                    ? const Center(child: Text('No exercises yet'))
                    : ListView.builder(
                        itemCount: _exercises.length,
                        itemBuilder: (context, i) {
                          final e = _exercises[i];
                          return Card(
                            child: ListTile(
                              title: Text(e['name']),
                              subtitle: Text('${e['sets']} x ${e['reps']} @ ${e['weight'] ?? '-'} kg'),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => setState(() => _exercises.removeAt(i)),
                              ),
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: state.loading
                    ? null
                    : () async {
                        if (_formKey.currentState?.saveAndValidate() ?? false) {
                          final data = _formKey.currentState!.value;
                          final payload = {
                            'id': DateTime.now().millisecondsSinceEpoch.toString(),
                            'name': data['name'],
                            'exercises': _exercises,
                            'createdAt': DateTime.now().toIso8601String(),
                          };

                          await notifier.addWorkoutPlan(payload);
                          if (ref.read(workoutPlanningNotifierProvider).error == null) {
                            ('/workouts');
                          } else {
                            // ignore: use_build_context_synchronously
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(ref.read(workoutPlanningNotifierProvider).error!)),
                            );
                          }
                        }
                      },
                child: state.loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Save Plan'),
              ),
            ],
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
                child: const Text('Add'),
              )
            ],
          ),
        ),
      ),
    );
  }
}