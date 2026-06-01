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
    test('loads trainings from items response', () async {
      final adapter = FakeDioAdapter({
        'GET /trainings': const FakeDioResponse(
          statusCode: 200,
          body: {
            'items': [
              {
                'id': 1,
                'title': 'Push day',
                'created_at': '2026-05-25T10:00:00Z',
                'sessions': [
                  {
                    'workout_type_id': 10,
                    'workout_type': {'name': 'Bench Press'},
                    'sets': [
                      {
                        'reps': 8,
                        'weight_kg': 80,
                        'distance_meters': null,
                        'duration_seconds': null,
                      },
                    ],
                  },
                ],
              },
            ],
          },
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
    });

    test('sends create training request body', () async {
      final adapter = FakeDioAdapter({
        'POST /trainings': const FakeDioResponse(statusCode: 201, body: {}),
      });
      final repository = TrainingsRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );
      const request = CreateTrainingRequest(
        title: 'Push day',
        sessions: [
          WorkoutSession(
            exerciseTitle: 'Bench Press',
            workoutTypeId: 10,
            sets: [
              WorkoutSet(
                reps: 8,
                weight: 80,
                distanceMeters: null,
                durationSeconds: null,
              ),
            ],
          ),
        ],
      );

      await repository.createTraining(request);

      expect(adapter.requests.single.method, 'POST');
      expect(adapter.requests.single.path, '/trainings');
      expect(adapter.requests.single.data, request.toJson());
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
