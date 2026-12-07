
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/exercise_entry.dart';
import '../models/workout.dart';
import '../providers/workout_provider.dart';

import 'package:geolocator/geolocator.dart';

class AddWorkoutScreen extends StatefulWidget {
  const AddWorkoutScreen({super.key});

  @override
  State<AddWorkoutScreen> createState() =>
      _AddWorkoutScreenState();
}

class _AddWorkoutScreenState extends State<AddWorkoutScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _durationController = TextEditingController();
  final _exerciseController = TextEditingController();
  final _setsController = TextEditingController();
  final _repsController = TextEditingController();
  final _weightController = TextEditingController();
  final _distanceController = TextEditingController();
  final _noteController = TextEditingController();

  String _selectedType = 'Silový tréning';
  double? _latitude;
  double? _longitude;
  bool _isLoadingLocation = false;
  final List<ExerciseEntry> _exercises = [];

  final List<String> _workoutTypes = [
    'Silový tréning',
    'Kardio',
    'Beh',
    'Plávanie',
    'Iné',
  ];

  bool get _isStrength => _selectedType == 'Silový tréning';

  bool get _hasDistance =>
      _selectedType == 'Beh' || _selectedType == 'Plávanie';

  @override
  void dispose() {
    _nameController.dispose();
    _durationController.dispose();
    _exerciseController.dispose();
    _setsController.dispose();
    _repsController.dispose();
    _weightController.dispose();
    _distanceController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  String? _validatePositiveInteger(String? value) {
    final number = int.tryParse(value?.trim() ?? '');

    if (number == null || number <= 0) {
      return 'Zadaj kladné celé číslo';
    }

    return null;
  }

  String? _validatePositiveDouble(String? value) {
    final number = double.tryParse(
      (value ?? '').trim().replaceAll(',', '.'),
    );

    if (number == null || !number.isFinite || number <= 0) {
      return 'Zadaj kladné číslo';
    }

    return null;
  }


  void _addExercise() {
    final name = _exerciseController.text.trim();
    final sets = int.tryParse(_setsController.text.trim());
    final reps = int.tryParse(_repsController.text.trim());
    final weight = double.tryParse(
      _weightController.text.trim().replaceAll(',', '.'),
    );

    if (name.isEmpty ||
        sets == null ||
        sets <= 0 ||
        reps == null ||
        reps <= 0 ||
        weight == null ||
        !weight.isFinite ||
        weight < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vyplň správne všetky údaje cviku.'),
        ),
      );
      return;
    }

    setState(() {
      _exercises.add(
        ExerciseEntry(
          name: name,
          sets: sets,
          reps: reps,
          weight: weight,
        ),
      );

      _exerciseController.clear();
      _setsController.clear();
      _repsController.clear();
      _weightController.clear();
    });
  }

  
    Future<void> _getCurrentLocation() async {
      setState(() {
        _isLoadingLocation = true;
      });

      try {
        bool serviceEnabled =
            await Geolocator.isLocationServiceEnabled();

        if (!serviceEnabled) {
          throw Exception('Zapni GPS v nastaveniach zariadenia.');
        }

        LocationPermission permission =
            await Geolocator.checkPermission();

        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }

        if (permission == LocationPermission.denied) {
          throw Exception('Prístup k polohe bol zamietnutý.');
        }

        if (permission == LocationPermission.deniedForever) {
          throw Exception(
            'Povoľ prístup k polohe v nastaveniach aplikácie.',
          );
        }

        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 20),
          ),
        );

        if (!mounted) return;

        setState(() {
          _latitude = position.latitude;
          _longitude = position.longitude;
        });
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Nepodarilo sa získať polohu: $e'),
          ),
        );
      } finally {
        if (mounted) {
          setState(() {
            _isLoadingLocation = false;
          });
        }
      }
    }


  void _saveWorkout() {
    if (!_formKey.currentState!.validate()) {
      return;
    }


    if (_isStrength && _exercises.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pridaj aspoň jeden cvik.'),
        ),
      );
      return;
    }


    double? distance;

    if (_hasDistance) {
      distance = double.parse(
        _distanceController.text.trim().replaceAll(',', '.'),
      );
    }

    
    final workout = Workout(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      type: _selectedType,
      date: DateTime.now(),
      duration: int.parse(_durationController.text.trim()),
      exercises: _isStrength
          ? List<ExerciseEntry>.of(_exercises)
          : <ExerciseEntry>[],
      note: _noteController.text.trim(),
      distance: distance,
      latitude: _latitude,
      longitude: _longitude,
    );


    context.read<WorkoutProvider>().addWorkout(workout);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nový tréning'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Informácie o tréningu',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Názov tréningu',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.edit),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Zadaj názov tréningu';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Typ tréningu',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: _workoutTypes.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedType = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _durationController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Trvanie (minúty)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.timer),
                ),
                validator: _validatePositiveInteger,
              ),

             
              if (_isStrength) ...[
                const SizedBox(height: 30),

                const Text(
                  'Cvik',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _exerciseController,
                  decoration: const InputDecoration(
                    labelText: 'Názov cviku',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.fitness_center),
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _setsController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Série',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: TextFormField(
                        controller: _repsController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Opakovania',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _weightController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Váha (kg)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.monitor_weight),
                  ),
                ),

                const SizedBox(height: 16),

                OutlinedButton.icon(
                  onPressed: _addExercise,
                  icon: const Icon(Icons.add),
                  label: const Text('Pridať cvik'),
                ),

                const SizedBox(height: 20),

                if (_exercises.isNotEmpty) ...[
                  const Text(
                    'Pridané cviky',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  ..._exercises.asMap().entries.map((entry) {
                    final index = entry.key;
                    final exercise = entry.value;

                    return Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.fitness_center,
                          color: Colors.orange,
                        ),
                        title: Text(exercise.name),
                        subtitle: Text(
                          '${exercise.sets} série × '
                          '${exercise.reps} opakovaní\n'
                          '${exercise.weight} kg',
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            setState(() {
                              _exercises.removeAt(index);
                            });
                          },
                        ),
                      ),
                    );
                  }),
                ],
              ],

              if (_hasDistance) ...[
                const SizedBox(height: 25),

                TextFormField(
                  controller: _distanceController,
                  keyboardType:
                      const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: _selectedType == 'Beh'
                        ? 'Vzdialenosť (km)'
                        : 'Vzdialenosť (m)',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.route),
                  ),
                  validator: _validatePositiveDouble,
                ),
              ],

              const SizedBox(height: 20),

              TextFormField(
                controller: _noteController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Poznámka (nepovinné)',
                  border: OutlineInputBorder(),
                ),
              ),


              const SizedBox(height: 25),

              const Text(
                'GPS poloha',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              OutlinedButton.icon(
                onPressed: _isLoadingLocation
                    ? null
                    : _getCurrentLocation,
                icon: _isLoadingLocation
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.my_location),
                label: Text(
                  _isLoadingLocation
                      ? 'Načítavam polohu...'
                      : 'Získať aktuálnu polohu',
                ),
              ),

              if (_latitude != null && _longitude != null) ...[
                const SizedBox(height: 12),

                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.location_on,
                      color: Colors.orange,
                    ),
                    title: const Text('Aktuálna poloha'),
                    subtitle: Text(
                      'Zemepisná šírka: ${_latitude!.toStringAsFixed(6)}\n'
                      'Zemepisná dĺžka: ${_longitude!.toStringAsFixed(6)}',
                    ),
                  ),
                ),
              ],


              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: _saveWorkout,
                icon: const Icon(Icons.save),
                label: const Text('Uložiť tréning'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}