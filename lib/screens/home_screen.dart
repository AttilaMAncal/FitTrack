
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/workout_provider.dart';
import 'workouts_screen.dart';
import 'add_workout_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final workoutProvider = context.watch<WorkoutProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('FitTrack'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Vitaj vo FitTrack!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Sleduj svoje tréningy a pokrok.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[400],
              ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.fitness_center,
                    title: 'Tréningy',
                    value: '${workoutProvider.totalWorkouts}',
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _buildStatCard(
                    icon: Icons.timer,
                    title: 'Minúty',
                    value: '${workoutProvider.totalMinutes}',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            const Text(
              'Moje tréningy',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            
            if (workoutProvider.workouts.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        Icons.sports_gymnastics,
                        size: 50,
                        color: Colors.grey[500],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Zatiaľ nemáš žiadne tréningy.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Pridaj svoj prvý tréning!',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.check_circle,
                    color: Colors.orange,
                  ),
                  title: Text(
                    'Počet tréningov: ${workoutProvider.totalWorkouts}',
                  ),
                  subtitle: const Text(
                    'Pozri si svoje tréningy v zozname.',
                  ),
                ),
              ),


            const SizedBox(height: 25),

            
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WorkoutsScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.list),
              label: const Text('Zobraziť tréningy'),
            ),


            const SizedBox(height: 12),

            
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddWorkoutScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Pridať tréning'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 22,
          horizontal: 12,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: Colors.orange,
            ),

            const SizedBox(height: 12),

            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}