import 'package:fitness_tracker/features/profile/data/models/profile_data.dart';
import 'package:fitness_tracker/features/profile/data/models/stats.dart';
import 'package:fitness_tracker/features/profile/data/models/user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('profile models', () {
    test('parses user from json', () {
      final user = User.fromJson({'email': 'alex@example.com', 'name': 'Alex'});

      expect(user.email, 'alex@example.com');
      expect(user.name, 'Alex');
    });

    test('stores user and stats in profile data', () {
      const user = User(email: 'alex@example.com', name: 'Alex');
      const stats = UserStats(
        totalWorkouts: 3,
        suggestion: 'Rest tomorrow.',
        lastTrainingDate: '2026-05-25T10:00:00Z',
        trainingsThisWeek: 2,
        totalExerciseSessions: 9,
      );

      const profileData = ProfileData(user: user, stats: stats);

      expect(profileData.user, same(user));
      expect(profileData.stats, same(stats));
    });
  });
}
