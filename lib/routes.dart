import 'package:go_router/go_router.dart';
import 'User accounts/domain/entities/user_entity.dart';
import 'User accounts/presentation/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'User accounts/presentation/screen/landing_screen.dart';
import 'User accounts/presentation/screen/login_screen.dart';
import 'User accounts/presentation/screen/signup_screen.dart';
import 'User accounts/presentation/screen/profile_setup_screen.dart';
import 'User accounts/presentation/screen/dashboard_screen.dart';

// Workout Planning Screens
import 'Workout Plan/presentation/screen/workout_dashboard_screen.dart';
import 'Workout plan/presentation/screen/create_workout_plan_screen.dart';
import 'Workout plan/presentation/screen/edit_workout_plan_screen.dart';
import 'Workout plan/presentation/screen/view_workout_plan_screen.dart';
import 'Workout tracking/presentation/screens/log_set_screen.dart';
import 'Workout tracking/presentation/screens/start_workout_screen.dart';
import 'Workout tracking/presentation/screens/todays_workout_screen.dart';
import 'Workout tracking/presentation/screens/workout_summary_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authState = ref.read(userNotifierProvider);
      final loggedIn = authState.user != null;
      final isTrainerOrAdmin = loggedIn &&
          (authState.user!.role == UserRole.trainer || authState.user!.role == UserRole.admin);

      // General auth guard
      if (!loggedIn &&
          state.uri.toString() != '/' &&
          state.uri.toString() != '/login' &&
          state.uri.toString() != '/signup') {
        return '/';
      }

      // Role-based guard for editing workout plans
      if (state.uri.toString().contains('/workouts/') &&
          state.uri.toString().contains('/edit') &&
          !isTrainerOrAdmin) {
        return '/dashboard'; // Redirect unauthorized users
      }

      return null;
    },
    routes: [
      // User Accounts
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
        // Add inside your GoRouter routes list:
        routes: [
          GoRoute(
            path: '/workout/today',
            builder: (ctx, st) => const TodaysWorkoutScreen(),
          ),

          GoRoute(
            path: '/workout/start/:planId',
            builder: (ctx, st) =>
                StartWorkoutScreen(planId: st.pathParameters['planId']!),
          ),

          GoRoute(
            path: '/workout/log-set/:exerciseId',
            builder: (ctx, st) =>
                LogSetScreen(exerciseId: st.pathParameters['exerciseId']!),
          ),

          GoRoute(
            path: '/workout/summary',
            builder: (ctx, st) => const WorkoutSummaryScreen(),
          ),
        ],
      ),
    ],
  );
});
