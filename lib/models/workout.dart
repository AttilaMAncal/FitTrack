
import 'exercise_entry.dart';

class Workout {
  final String id;
  final String name;
  final String type;
  final DateTime date;
  final int duration;
  final List<ExerciseEntry> exercises;
  final String note;
  final double? distance;
  final double? latitude;
  final double? longitude;

  Workout({
    required this.id,
    required this.name,
    required this.type,
    required this.date,
    required this.duration,
    required this.exercises,
    required this.note,
    this.distance,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'date': date.toIso8601String(),
      'duration': duration,
      'exercises': exercises
          .map((exercise) => exercise.toJson())
          .toList(),
      'note': note,
      'distance': distance,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      date: DateTime.parse(json['date'] as String),
      duration: json['duration'] as int,
      exercises: (json['exercises'] as List)
          .map(
            (exercise) => ExerciseEntry.fromJson(
              Map<String, dynamic>.from(exercise as Map),
            ),
          )
          .toList(),
      note: json['note'] as String,
      distance: (json['distance'] as num?)?.toDouble(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }
}