import 'package:fitness_tracker/features/exercises/data/exercises_repository_impl.dart';
import 'package:fitness_tracker/features/exercises/data/muscle_groups_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';

import '../../../helpers/fake_dio_adapter.dart';

void main() {
  group('Exercise repositories', () {
    test('loads muscle groups from API', () async {
      final adapter = FakeDioAdapter({
        'GET /muscle-groups': const FakeDioResponse(
          statusCode: 200,
          body: [
            {'id': 1, 'name': 'Chest'},
            {'id': 2, 'name': 'Back'},
          ],
        ),
      });
      final repository = MuscleGroupsRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );

      final groups = await repository.getMuscleGroups();

      expect(groups, hasLength(2));
      expect(groups.first.name, 'Chest');
      expect(adapter.requests.single.path, '/muscle-groups');
    });

    test('loads exercises for selected muscle group from API', () async {
      final adapter = FakeDioAdapter({
        'GET /muscle-groups/1/workout-types': const FakeDioResponse(
          statusCode: 200,
          body: [
            {
              'id': 10,
              'name': 'Bench Press',
              'description': 'Classic barbell chest press.',
            },
          ],
        ),
      });
      final repository = ExercisesRepositoryImpl(
        buildTestDio(adapter),
        Logger(level: Level.off),
      );

      final exercises = await repository.getExercises(1);

      expect(exercises, hasLength(1));
      expect(exercises.single.id, 10);
      expect(exercises.single.name, 'Bench Press');
      expect(adapter.requests.single.path, '/muscle-groups/1/workout-types');
    });
  });
}
