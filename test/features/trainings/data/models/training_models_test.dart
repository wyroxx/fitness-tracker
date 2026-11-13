import 'package:fitness_tracker/features/trainings/data/models/create_training_request.dart';
import 'package:fitness_tracker/features/trainings/data/models/training.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_set.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('serializes the Swift-compatible envelope with stable UTC date', () {
    final request = CreateTrainingRequest(
      title: 'Pull day',
      startedAt: DateTime.parse('2026-05-25T13:00:00+03:00'),
      sessions: const [
        WorkoutSession(
          exerciseTitle: 'Pull ups',
          workoutTypeId: 7,
          sets: [
            WorkoutSet(reps: 12, weight: null),
            WorkoutSet(reps: 8, weight: 0),
            WorkoutSet(reps: null, weight: null),
          ],
        ),
      ],
    );
    expect(request.toJson(), {
      'title': 'Pull day',
      'started_at': '2026-05-25T10:00:00.000Z',
      'sessions': [
        {
          'title': 'Pull day',
          'started_at': '2026-05-25T10:00:00.000Z',
          'exercises': [
            {
              'id': 7,
              'name': 'Pull ups',
              'sets': [
                {'set_number': 1, 'reps': 12},
                {'set_number': 2, 'reps': 8, 'weight': 0},
                {'set_number': 3},
              ],
            },
          ],
        },
      ],
    });
    expect(request.toJson(), request.toJson());
  });

  test('parses IDs, date, exercises and optional set metrics', () {
    final training = Training.fromJson({
      'id': 42,
      'title': 'Pull day',
      'started_at': '2026-05-25T10:00:00.123456Z',
      'exercises': [
        {
          'id': 7,
          'name': 'Pull ups',
          'sets': [
            {'set_number': 4, 'reps': 12, 'weight': 0},
            {'set_number': 5},
          ],
        },
      ],
    });
    expect(training.id, 42);
    expect(training.startedAt, DateTime.utc(2026, 5, 25, 10, 0, 0, 123, 456));
    expect(training.sessions.single.exerciseTitle, 'Pull ups');
    expect(training.sessions.single.workoutTypeId, 7);
    expect(training.sessions.single.sets.first.setNumber, 4);
    expect(training.sessions.single.sets.first.weight, 0);
    expect(training.sessions.single.sets.last.reps, isNull);
    expect(training.sessions.single.toJson()['sets'], [
      {'set_number': 4, 'reps': 12, 'weight': 0},
      {'set_number': 5},
    ]);
  });

  test('parses empty exercises', () {
    final training = Training.fromJson({
      'id': 1,
      'title': 'Empty',
      'started_at': '2026-05-25T10:00:00Z',
      'exercises': [],
    });
    expect(training.sessions, isEmpty);
  });
}
