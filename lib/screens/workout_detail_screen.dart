
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/workout_provider.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String workoutId;

  const WorkoutDetailScreen({
    super.key,
    required this.workoutId,
  });

  @override
  Widget build(BuildContext context) {
    final workout = context.watch<WorkoutProvider>()
        .getWorkoutById(workoutId);

    if (workout == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Detail tréningu'),
        ),
        body: const Center(
          child: Text('Tréning sa nenašiel.'),
        ),
      );
    }

    final date = workout.date;
    final formattedDate = '${date.day}.${date.month}.${date.year}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail tréningu'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            workout.name,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(
                      Icons.fitness_center,
                      color: Colors.orange,
                    ),
                    title: const Text('Typ tréningu'),
                    subtitle: Text(workout.type),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.calendar_today,
                      color: Colors.orange,
                    ),
                    title: const Text('Dátum'),
                    subtitle: Text(formattedDate),
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.timer,
                      color: Colors.orange,
                    ),
                    title: const Text('Trvanie'),
                    subtitle: Text('${workout.duration} min'),
                  ),

                  
                  if (workout.distance != null)
                    ListTile(
                      leading: const Icon(
                        Icons.route,
                        color: Colors.orange,
                      ),
                      title: const Text('Vzdialenosť'),
                      subtitle: Text(
                        '${workout.distance} '
                        '${workout.type == 'Plávanie' ? 'm' : 'km'}',
                      ),
                    ),

                  if (workout.latitude != null &&
                      workout.longitude != null)
                    ListTile(
                      leading: const Icon(
                        Icons.location_on,
                        color: Colors.orange,
                      ),
                      title: const Text('GPS poloha'),
                      subtitle: Text(
                        'Zemepisná šírka: '
                        '${workout.latitude!.toStringAsFixed(6)}\n'
                        'Zemepisná dĺžka: '
                        '${workout.longitude!.toStringAsFixed(6)}',
                      ),
                    ),
                ],
              ),
            ),
          ),


          const SizedBox(height: 25),

          
          if (workout.type == 'Silový tréning') ...[
            const SizedBox(height: 25),

            const Text(
              'Cviky',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ...workout.exercises.map(
              (exercise) => Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.sports_gymnastics,
                    color: Colors.orange,
                  ),
                  title: Text(exercise.name),
                  subtitle: Text(
                    '${exercise.sets} série × '
                    '${exercise.reps} opakovaní\n'
                    '${exercise.weight} kg',
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: 25),

          const Text(
            'Poznámka',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            workout.note.isEmpty
                ? 'Bez poznámky'
                : workout.note,
          ),

          const SizedBox(height: 35),

          ElevatedButton.icon(
            onPressed: () {
              context.read<WorkoutProvider>()
                  .deleteWorkout(workoutId);

              Navigator.pop(context);
            },
            icon: const Icon(Icons.delete),
            label: const Text('Vymazať tréning'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}