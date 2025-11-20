import 'package:go_router/go_router.dart';
import '../presentation/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import './screen/landing_screen.dart';
import './screen/login_screen.dart';
import './screen/signup_screen.dart';
import './screen/profile_setup_screen.dart';
import './screen/dashboard_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
return GoRouter(
initialLocation: '/',
redirect: (context, state) {
final authState = ref.read(userNotifierProvider);
final loggedIn = authState.user != null;


if (!loggedIn && state.uri.toString() != '/' && state.uri.toString() != '/login' && state.uri.toString() != '/signup') {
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
],
);
});