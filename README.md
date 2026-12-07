# FitTrack – Workout Tracker

FitTrack is a mobile workout tracking application built with **Flutter** and **Dart**. It allows users to record, manage, and view their workouts through a simple and user-friendly interface.

The application was developed as a university project for a mobile application development course.

## Features

- Add, view, and delete workouts
- View workout history and detailed workout information
- Track the total number of workouts and total exercise duration
- Choose between different workout types: Strength Training, Cardio, Running, Swimming, and Other
- Add multiple exercises to strength training workouts
- Record sets, repetitions, and weights for each exercise
- Track distance for running and swimming workouts
- Get the device's current GPS location
- Save GPS coordinates with individual workouts
- Display saved GPS coordinates in workout details

## Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform mobile application development |
| Dart | Programming language |
| Provider | State management |
| Geolocator | GPS location services |
| Material Design 3 | User interface design |

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── workout.dart
│   └── exercise_entry.dart
├── providers/
│   └── workout_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── workouts_screen.dart
│   ├── workout_detail_screen.dart
│   └── add_workout_screen.dart
└── widgets/
    └── workout_card.dart
```

### File Descriptions

- **main.dart** – Initializes the application, configures the theme, and registers Provider.
- **models/** – Contains the Workout and ExerciseEntry data models.
- **providers/** – Manages workout data and notifies the UI when changes occur.
- **screens/** – Contains the application's main screens.
- **widgets/** – Contains reusable UI components.

## GPS Functionality

FitTrack uses the **geolocator** package to access the device's current GPS location.

When the user taps the **Get Current Location** button, the application checks location permissions and retrieves the device's latitude and longitude.

The GPS coordinates are associated with the workout when it is saved and displayed on the workout details screen.

Location tracking is optional. Users can save workouts without providing GPS coordinates.

The application retrieves the current location on demand; it does not continuously track workout routes.

## Installation

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android emulator or physical Android device

## State Management

FitTrack uses **Provider** and **ChangeNotifier** for state management.

The `WorkoutProvider` class manages the list of workouts and provides methods for adding, deleting, and retrieving workout information.

The `notifyListeners()` method updates the user interface whenever workout data changes.

## Navigation

The application contains four main screens:

1. **HomeScreen** – Displays workout statistics.
2. **WorkoutsScreen** – Shows the list of saved workouts.
3. **AddWorkoutScreen** – Provides a form for creating workouts and obtaining GPS coordinates.
4. **WorkoutDetailScreen** – Displays workout information and allows users to delete workouts.

Navigation between screens is implemented using `Navigator.push()` and `Navigator.pop()`.

## Data Storage

Workout data is currently stored **in memory using Provider**.

The application does not use a database or persistent local storage. All saved workouts are lost when the application is fully restarted.

## Project Requirements

The application demonstrates the following Flutter concepts:

- Multiple screens and navigation
- User input and form validation
- State management with Provider
- Custom data models
- Data passing between screens and callback functions
- Responsive layouts using Column, Row, and ListView
- Native device functionality using GPS location services

## Author

**Attila Mancal**

University Project – Mobile Application Development