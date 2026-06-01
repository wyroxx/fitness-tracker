import 'package:fitness_tracker/features/auth/data/models/login_request.dart';
import 'package:fitness_tracker/features/auth/data/models/register_request.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('auth request models', () {
    test('serializes login request', () {
      const request = LoginRequest(
        email: 'user@example.com',
        password: 'password1',
      );

      expect(request.toJson(), {
        'email': 'user@example.com',
        'password': 'password1',
      });
    });

    test('serializes register request', () {
      final request = RegisterRequest(
        name: 'Alex',
        email: 'alex@example.com',
        password: 'password1',
      );

      expect(request.toJson(), {
        'name': 'Alex',
        'email': 'alex@example.com',
        'password': 'password1',
      });
    });
  });
}
