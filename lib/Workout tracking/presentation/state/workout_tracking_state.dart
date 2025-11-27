
import 'package:equatable/equatable.dart';
import '../../domain/entities/workout_session.dart';

class WorkoutTrackingState extends Equatable {
  final bool isLoading;
  final List<WorkoutSession> completedSessions;
  final WorkoutSession? activeSession;
  final String? errorMessage;
  final String? todaysPlan;
  final String? sets;
  final String? exercises;

  const WorkoutTrackingState({
    this.isLoading = false,
    this.completedSessions = const [],
    this.activeSession,
    this.errorMessage,
    this.todaysPlan,
    this.sets = '',
    this.exercises = '',

  });


  WorkoutTrackingState copyWith({
    bool? isLoading,
    List<WorkoutSession>? completedSessions,
    WorkoutSession? activeSession,
    String? errorMessage,
    String? exercises,
  }) {
    return WorkoutTrackingState(
      isLoading: isLoading ?? this.isLoading,
      completedSessions: completedSessions ?? this.completedSessions,
      activeSession: activeSession ?? this.activeSession,
      errorMessage: errorMessage,
      exercises: exercises ?? this.exercises,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        completedSessions,
        activeSession,
        errorMessage,
        todaysPlan,
        sets,
        exercises,
      ];
}
