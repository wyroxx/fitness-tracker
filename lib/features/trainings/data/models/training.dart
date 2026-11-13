import 'package:fitness_tracker/core/utils/date_formatter.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';

class Training {
  final int id;
  final String title;
  final DateTime startedAt;
  final List<WorkoutSession> sessions;

  const Training({
    required this.id,
    required this.title,
    required this.startedAt,
    required this.sessions,
  });

  String get date => formatTrainingDate(startedAt.toIso8601String());

  factory Training.fromJson(Map<String, dynamic> json) => Training(
    id: json['id'] as int,
    title: json['title'] as String,
    startedAt: DateTime.parse(json['started_at'] as String),
    sessions: (json['exercises'] as List<dynamic>)
        .map((value) => WorkoutSession.fromJson(value as Map<String, dynamic>))
        .toList(),
  );
}
