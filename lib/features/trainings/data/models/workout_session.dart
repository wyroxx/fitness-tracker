import 'package:fitness_tracker/features/trainings/data/models/workout_set.dart';

class WorkoutSession {
  final String exerciseTitle;
  final List<WorkoutSet> sets;
  final int workoutTypeId;

  const WorkoutSession({
    required this.exerciseTitle,
    required this.sets,
    required this.workoutTypeId,
  });

  factory WorkoutSession.fromJson(Map<String, dynamic> json) {
    final sets = json['sets'] as List<dynamic>? ?? [];
    return WorkoutSession(
      exerciseTitle: json['name'] as String,
      workoutTypeId: json['id'] as int,
      sets: sets
          .map((json) => WorkoutSet.fromJson(json as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': workoutTypeId,
    'name': exerciseTitle,
    'sets': [
      for (var i = 0; i < sets.length; i++)
        sets[i].toJson(fallbackNumber: i + 1),
    ],
  };
}
