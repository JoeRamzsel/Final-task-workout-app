import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'User accounts/presentation/screen/landing_screen.dart';
import 'User accounts/presentation/screen/login_screen.dart';
import 'User accounts/presentation/screen/signup_screen.dart';
import 'User accounts/presentation/screen/profile_setup_screen.dart';
import 'User accounts/presentation/screen/dashboard_screen.dart';
import 'Workout Plan/presentation/screen/workout_dashboard_screen.dart';
import 'Workout Plan/presentation/screen/create_workout_plan_screen.dart';
import 'Workout Plan/presentation/screen/edit_workout_plan_screen.dart';
import 'Workout Plan/presentation/screen/view_workout_plan_screen.dart';
import 'Workout tracking/presentation/screens/log_set_screen.dart';
import 'Workout tracking/presentation/screens/start_workout_screen.dart';
import 'Workout tracking/presentation/screens/todays_workout_screen.dart';
import 'Workout tracking/presentation/screens/workout_summary_screen.dart';
import 'Progress/presentation/screen/progress_menu_screen.dart';
import 'Progress/presentation/screen/progress_stats_screen.dart';
import 'Progress/presentation/screen/workout_history_screen.dart';
import 'Progress/presentation/screen/workout_history_detail_screen.dart';
import 'User accounts/presentation/providers.dart';


final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authState = ref.read(userNotifierProvider);
      final loggedIn = authState.user != null;

      // global auth guard
      if (!loggedIn &&
          state.uri.toString() != '/' &&
          state.uri.toString() != '/login' &&
          state.uri.toString() != '/signup') {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (ctx, st) => const LandingScreen()),
      GoRoute(path: '/login', builder: (ctx, st) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (ctx, st) => const SignUpScreen()),
      GoRoute(path: '/profile-setup', builder: (ctx, st) => const ProfileSetupScreen()),
      GoRoute(path: '/dashboard', builder: (ctx, st) => const DashboardScreen()),

      // Workout Planning
      GoRoute(path: '/workouts', builder: (ctx, st) => const WorkoutDashboardScreen()),
      GoRoute(path: '/workouts/create', builder: (ctx, st) => const CreateWorkoutPlanScreen()),
      GoRoute(
        path: '/workouts/:id',
        builder: (ctx, st) => ViewWorkoutPlanScreen(planId: st.pathParameters['id']!),
      ),
      GoRoute(
        path: '/workouts/:id/edit',
        builder: (ctx, st) => EditWorkoutPlanScreen(planId: st.pathParameters['id']!),
      ),

      // Workout Tracking
      GoRoute(path: '/workout/today', builder: (ctx, st) => const TodaysWorkoutScreen()),
      GoRoute(
        path: '/workout/start/:planId',
        builder: (ctx, st) => StartWorkoutScreen(planId: st.pathParameters['planId']!),
      ),
      GoRoute(
        path: '/workout/log-set/:exerciseId',
        builder: (ctx, st) => LogSetScreen(exerciseId: st.pathParameters['exerciseId']!),
      ),
      GoRoute(path: '/workout/summary', builder: (ctx, st) => const WorkoutSummaryScreen()),

      // Progress Tracking
      GoRoute(path: '/progress', builder: (ctx, st) => const ProgressMenuScreen()),
      GoRoute(path: '/progress/stats', builder: (ctx, st) => const ProgressStatsScreen()),
      GoRoute(path: '/progress/history', builder: (ctx, st) => const WorkoutHistoryScreen()),
      GoRoute(
        path: '/progress/history/:id',
        builder: (ctx, st) => WorkoutHistoryDetailScreen(workoutId: st.pathParameters['id']!),
      ),
    ],
  );
});
