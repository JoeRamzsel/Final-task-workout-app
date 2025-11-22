import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:workout_app/Workout%20plan/domain/entities/workout_plan_entity.dart';
import '../providers.dart';

class EditWorkoutPlanScreen extends ConsumerStatefulWidget {
  final String planId;
  const EditWorkoutPlanScreen({super.key, required this.planId});

  @override
  ConsumerState<EditWorkoutPlanScreen> createState() => _EditWorkoutPlanScreenState();
}

class _EditWorkoutPlanScreenState extends ConsumerState<EditWorkoutPlanScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  List<Map<String, dynamic>> _exercises = [];

  @override
  void initState() {
    super.initState();
    final state = ref.read(workoutPlanningNotifierProvider);
    // Use try/catch because firstWhere without an orElse will throw if not found,
    // and providing orElse that returns null conflicts with the expected return type.
    WorkoutPlanEntity? plan;
    try {
      plan = state.workoutPlans.firstWhere((p) => p.id == widget.planId);
    } catch (_) {
      plan = null;
    }
    if (plan != null) {
      _exercises = List<Map<String, dynamic>>.from(plan.exercises);
      // Patch the form after the first frame so the FormBuilder state exists.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _formKey.currentState?.patchValue({'name': plan?.id});
      });
    }
    }

  void _addExercise() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _AddExerciseSheet(),
    );

    if (result != null) setState(() => _exercises.add(result));
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(workoutPlanningNotifierProvider.notifier);
    final state = ref.watch(workoutPlanningNotifierProvider);

    final WorkoutPlanEntity? plan = state.workoutPlans.any((p) => p.id == widget.planId)
        ? state.workoutPlans.firstWhere((p) => p.id == widget.planId)
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Plan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'name',
                initialValue: plan?.name,
                decoration: const InputDecoration(labelText: 'Workout Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a workout name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(onPressed: _addExercise, icon: const Icon(Icons.add), label: const Text('Add Exercise')),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: _exercises.length,
                  itemBuilder: (context, i) {
                    final e = _exercises[i];
                    return Card(
                      child: ListTile(
                        title: Text(e['name']),
                        subtitle: Text('${e['sets']} x ${e['reps']}'),
                        trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => setState(() => _exercises.removeAt(i))),
                      ),
                    );
                  },
                ),
              ),
              ElevatedButton(
                onPressed: state.loading
                    ? null
                    : () async {
                        if (_formKey.currentState?.saveAndValidate() ?? false) {
                          final data = _formKey.currentState!.value;
                          final payload = {
                            'name': data['name'],
                            'exercises': _exercises,
                          };

                          await notifier.editWorkoutPlan(widget.planId, payload);
                          if (ref.read(workoutPlanningNotifierProvider).error == null) {
                            ('/workouts/${widget.planId}');
                          } else {
                            // ignore: use_build_context_synchronously
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ref.read(workoutPlanningNotifierProvider).error!)));
                          }
                        }
                      },
                child: state.loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reuse _AddExerciseSheet from create screen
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
              FormBuilderTextField(name: 'name', decoration: const InputDecoration(labelText: 'Exercise Name'), validator: FormBuilderValidators.required()),
              FormBuilderTextField(name: 'sets', decoration: const InputDecoration(labelText: 'Sets'), validator: FormBuilderValidators.compose([FormBuilderValidators.required(), FormBuilderValidators.integer()]), keyboardType: TextInputType.number),
              FormBuilderTextField(name: 'reps', decoration: const InputDecoration(labelText: 'Reps'), validator: FormBuilderValidators.compose([FormBuilderValidators.required(), FormBuilderValidators.integer()]), keyboardType: TextInputType.number),
              FormBuilderTextField(name: 'weight', decoration: const InputDecoration(labelText: 'Weight (kg) - optional'), keyboardType: TextInputType.number),
              FormBuilderTextField(name: 'rest', decoration: const InputDecoration(labelText: 'Rest (seconds) - optional'), keyboardType: TextInputType.number),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: () { if (_formKey.currentState?.saveAndValidate() ?? false) { final val = _formKey.currentState!.value; Navigator.of(context).pop({ 'name': val['name'], 'sets': int.parse(val['sets']), 'reps': int.parse(val['reps']), 'weight': val['weight'] != null ? double.tryParse(val['weight']) : null, 'rest': val['rest'] != null ? int.tryParse(val['rest']) : null, }); } }, child: const Text('Add'))
            ],
          ),
        ),
      ),
    );
  }
}