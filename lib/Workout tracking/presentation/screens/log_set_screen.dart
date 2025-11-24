import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'package:go_router/go_router.dart';

class LogSetScreen extends ConsumerStatefulWidget {
  final String exerciseId;

  const LogSetScreen({super.key, required this.exerciseId});

  @override
  ConsumerState createState() => _LogSetScreenState();
}

class _LogSetScreenState extends ConsumerState<LogSetScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Log Set")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'reps',
                decoration: const InputDecoration(labelText: "Reps completed"),
                keyboardType: TextInputType.number,
              ),
              FormBuilderTextField(
                name: 'weight',
                decoration: const InputDecoration(labelText: "Weight used (kg)"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final data = _formKey.currentState!.saveAndValidate()
                      ? _formKey.currentState!.value
                      : null;
                  if (data == null) return;

                  ref
                      .read(workoutTrackingNotifierProvider.notifier)
                      .recordSet({
                    "exerciseId": widget.exerciseId,
                    "reps": int.tryParse(data['reps'] ?? '0'),
                    "weight": double.tryParse(data['weight'] ?? '0')
                  });

                  context.pop();
                },
                child: const Text("Save Set"),
              ),
              TextButton(
                onPressed: () {
                  ref.read(workoutTrackingNotifierProvider.notifier).recordSet({
                    "exerciseId": widget.exerciseId,
                    "skipped": true,
                  });
                  context.pop();
                },
                child: const Text("Skip Set"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
