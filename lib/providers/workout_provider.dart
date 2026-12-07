
import 'package:flutter/material.dart';

import '../models/workout.dart';

class WorkoutProvider extends ChangeNotifier {
  final List<Workout> _workouts = [];

  List<Workout> get workouts => List.unmodifiable(_workouts);

  int get totalWorkouts => _workouts.length;

  int get totalMinutes {
    return _workouts.fold(
      0,
      (sum, workout) => sum + workout.duration,
    );
  }

  void addWorkout(Workout workout) {
    _workouts.add(workout);
    notifyListeners();
  }

  void deleteWorkout(String id) {
    _workouts.removeWhere((workout) => workout.id == id);
    notifyListeners();
  }

  Workout? getWorkoutById(String id) {
    for (final workout in _workouts) {
      if (workout.id == id) {
        return workout;
      }
    }
    return null;
  }
}