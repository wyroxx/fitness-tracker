import 'package:fitness_tracker/core/utils/validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validator', () {
    late Validator validator;

    setUp(() {
      validator = Validator();
    });

    test('validates email and trims surrounding spaces', () {
      expect(validator.validateEmail(null), 'Email is required');
      expect(validator.validateEmail('   '), 'Email is required');
      expect(validator.validateEmail('not-an-email'), 'Invalid email');
      expect(validator.validateEmail('  user@example.com  '), isNull);
    });

    test('validates password and trims surrounding spaces', () {
      expect(validator.validatePassword(null), 'Password is required');
      expect(validator.validatePassword('   '), 'Password is required');
      expect(
        validator.validatePassword('abc123'),
        'Password must be at least 8 characters long',
      );
      expect(
        validator.validatePassword('abcdefgh'),
        'Password must contain a letter and a number',
      );
      expect(validator.validatePassword('  password1  '), isNull);
    });

    test('validates name and trims surrounding spaces', () {
      expect(validator.validateName(null), 'Name is required');
      expect(validator.validateName('   '), 'Name is required');
      expect(validator.validateName('  Alex  '), isNull);
    });
  });
}
