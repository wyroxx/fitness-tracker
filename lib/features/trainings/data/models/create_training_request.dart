import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';

class CreateTrainingRequest {
  final String title;
  final DateTime startedAt;
  final List<WorkoutSession> sessions;

  const CreateTrainingRequest({
    required this.title,
    required this.startedAt,
    required this.sessions,
  });

  Map<String, dynamic> toJson() {
    final timestamp = startedAt.toUtc().toIso8601String();
    return {
      'title': title,
      'started_at': timestamp,
      'sessions': [
        {
          'title': title,
          'started_at': timestamp,
          'exercises': sessions.map((session) => session.toJson()).toList(),
        },
      ],
    };
  }
}
