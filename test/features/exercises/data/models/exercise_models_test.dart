import 'package:fitness_tracker/features/exercises/data/models/exercise.dart';
import 'package:fitness_tracker/features/exercises/data/models/muscle_group.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('exercise models', () {
    test('parses muscle group from json', () {
      final group = MuscleGroup.fromJson({'id': 1, 'name': 'Chest'});

      expect(group.id, 1);
      expect(group.name, 'Chest');
    });

    test('parses exercise from json', () {
      final exercise = Exercise.fromJson({
        'id': 7,
        'name': 'Bench Press',
        'description': 'Classic barbell chest press.',
      });

      expect(exercise.id, 7);
      expect(exercise.name, 'Bench Press');
      expect(exercise.description, 'Classic barbell chest press.');
    });
  });
}
