import 'package:fitness_tracker/features/profile/data/models/stats.dart';
import 'package:fitness_tracker/features/profile/data/profile_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';

import '../../../helpers/fake_dio_adapter.dart';

void main() {
  group('ProfileRepositoryImpl', () {
    test('loads current user', () async {
      final adapter = FakeDioAdapter({
        'GET /users/me': const FakeDioResponse(
          statusCode: 200,
          body: {'email': 'alex@example.com', 'name': 'Alex'},
        ),
      });
      final repository = ProfileRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );

      final user = await repository.getUser();

      expect(user.email, 'alex@example.com');
      expect(user.name, 'Alex');
    });

    test('loads stats', () async {
      final adapter = FakeDioAdapter({
        'GET /profile/stats': const FakeDioResponse(
          statusCode: 200,
          body: {
            'total_workouts': 4,
            'ai_insight': 'Add more rest.',
            'last_training_at': '2026-05-25T10:00:00Z',
            'trainings_this_week': 2,
            'total_exercise_sessions': 12,
          },
        ),
      });
      final repository = ProfileRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );

      final stats = await repository.getStats();

      expect(stats.totalWorkouts, 4);
      expect(stats.suggestion, 'Add more rest.');
    });

    test('uses fallback when suggestion is blank', () async {
      final adapter = FakeDioAdapter({
        'GET /suggest-workout': const FakeDioResponse(
          statusCode: 200,
          body: {'suggestion': '   '},
        ),
      });
      final repository = ProfileRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );

      final suggestion = await repository.getSuggestion();

      expect(suggestion, UserStats.emptySuggestion);
    });
  });
}
