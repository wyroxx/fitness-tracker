import 'package:flutter_riverpod/flutter_riverpod.dart';

const registrationSuccessMessage = 'Account created successfully';

final authUiEventsProvider = NotifierProvider<AuthUiEvents, String?>(
  AuthUiEvents.new,
);

class AuthUiEvents extends Notifier<String?> {
  @override
  String? build() => null;

  void showRegistrationSuccess() {
    state = registrationSuccessMessage;
  }

  String? consumeMessage() {
    final message = state;
    state = null;
    return message;
  }
}
