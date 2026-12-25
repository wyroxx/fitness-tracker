import 'package:fitness_tracker/core/network/api_exception.dart';
import 'package:fitness_tracker/features/trainings/data/models/create_training_request.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_set.dart';
import 'package:fitness_tracker/features/trainings/data/trainings_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';

import '../../../helpers/fake_dio_adapter.dart';

void main() {
  group('TrainingsRepositoryImpl', () {
    test('loads trainings from bare array response', () async {
      final adapter = FakeDioAdapter({
        'GET /trainings': const FakeDioResponse(
          statusCode: 200,
          body: [
            {
              'id': 1,
              'title': 'Push day',
              'started_at': '2026-05-25T10:00:00Z',
              'exercises': [
                {
                  'id': 10,
                  'name': 'Bench Press',
                  'sets': [
                    {'set_number': 1, 'reps': 8, 'weight': 62.5},
                  ],
                },
              ],
            },
          ],
        ),
      });
      final repository = TrainingsRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );

      final trainings = await repository.getTrainings();

      expect(trainings, hasLength(1));
      expect(trainings.single.title, 'Push day');
      expect(trainings.single.sessions.single.workoutTypeId, 10);
      expect(trainings.single.sessions.single.sets.single.weight, 62.5);
    });

    test('sends create training request body', () async {
      final adapter = FakeDioAdapter({
        'POST /trainings': const FakeDioResponse(statusCode: 201, body: {}),
      });
      final repository = TrainingsRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );
      final request = CreateTrainingRequest(
        title: 'Push day',
        startedAt: DateTime.utc(2026, 5, 25, 10),
        sessions: const [
          WorkoutSession(
            exerciseTitle: 'Bench Press',
            workoutTypeId: 10,
            sets: [WorkoutSet(reps: 8, weight: 62.5)],
          ),
        ],
      );

      await repository.createTraining(request);

      expect(adapter.requests.single.method, 'POST');
      expect(adapter.requests.single.path, '/trainings');
      expect(adapter.requests.single.data, {
        'title': 'Push day',
        'started_at': '2026-05-25T10:00:00.000Z',
        'sessions': [
          {
            'title': 'Push day',
            'started_at': '2026-05-25T10:00:00.000Z',
            'exercises': [
              {
                'id': 10,
                'name': 'Bench Press',
                'sets': [
                  {'set_number': 1, 'reps': 8, 'weight': 62.5},
                ],
              },
            ],
          },
        ],
      });
    });

    test('loads empty history', () async {
      final adapter = FakeDioAdapter({
        'GET /trainings': const FakeDioResponse(statusCode: 200, body: []),
      });
      final repository = TrainingsRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );
      expect(await repository.getTrainings(), isEmpty);
    });

    test('deletes using the ID received from the backend', () async {
      final adapter = FakeDioAdapter({
        'GET /trainings': const FakeDioResponse(
          statusCode: 200,
          body: [
            {
              'id': 42,
              'title': 'Workout',
              'started_at': '2026-05-25T10:00:00Z',
              'exercises': [],
            },
          ],
        ),
        'DELETE /trainings/42': const FakeDioResponse(statusCode: 204),
      });
      final repository = TrainingsRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );
      final trainings = await repository.getTrainings();
      await repository.deleteTraining(trainings.single.id);
      expect(adapter.requests.last.path, '/trainings/42');
    });

    test('maps delete errors to api exceptions', () async {
      final adapter = FakeDioAdapter({
        'DELETE /trainings/7': const FakeDioResponse(
          statusCode: 500,
          body: {'error': 'Database is down'},
        ),
      });
      final repository = TrainingsRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );

      await expectLater(
        repository.deleteTraining(7),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
