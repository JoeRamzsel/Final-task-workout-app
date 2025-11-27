import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import '../../domain/entities/user_entity.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userNotifierProvider);
    final user = userState.user;

    if (user == null) {
      // redirect to landing page if not logged in
      Future.microtask(() => context.go('/'));
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final isTrainerOrAdmin =
        user.role == UserRole.trainer || user.role == UserRole.admin;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurpleAccent, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome section
            Text(
              'Welcome, Alecanio!',
              style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'The Best Fit Gym For Your Fitness Journey',
              style: const TextStyle(fontSize: 16, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Feature Grid
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _buildFeatureCard(
                    icon: Icons.fitness_center,
                    label: "Workout Plans",
                    color: Colors.orangeAccent,
                    onTap: () => context.go('/workouts'),
                  ),
                  if (isTrainerOrAdmin)
                    _buildFeatureCard(
                      icon: Icons.add,
                      label: "Create Workout",
                      color: Colors.greenAccent,
                      onTap: () => context.go('/workouts/create'),
                    ),
                  _buildFeatureCard(
                    icon: Icons.play_arrow,
                    label: "Today's Workout",
                    color: Colors.blueAccent,
                    onTap: () => context.go('/workout/today'),
                  ),
                  _buildFeatureCard(
                    icon: Icons.bar_chart,
                    label: "Workout Summary",
                    color: Colors.pinkAccent,
                    onTap: () => context.go('/workout/summary'),
                  ),
                  _buildFeatureCard(
                    icon: Icons.show_chart,
                    label: "Progress Menu",
                    color: Colors.tealAccent,
                    onTap: () => context.go('/progress'),
                  ),
                  _buildFeatureCard(
                    icon: Icons.analytics,
                    label: "Progress Stats",
                    color: Colors.amberAccent,
                    onTap: () => context.go('/progress/stats'),
                  ),
                ],
              ),
            ),

            // Logout button
            ElevatedButton.icon(
              onPressed: () async {
                await ref.read(userNotifierProvider.notifier).logout();
                context.go('/login');
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.85),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.5),
              offset: const Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
