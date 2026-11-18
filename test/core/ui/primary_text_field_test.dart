import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:fitness_tracker/core/ui/primary_text_field.dart';
import 'package:fitness_tracker/core/utils/validator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows validation error from validator', (tester) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController(text: 'invalid-email');
    final validator = Validator();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Form(
            key: formKey,
            child: PrimaryTextField(
              hintText: 'Email',
              obscureText: false,
              controller: controller,
              validator: validator.validateEmail,
            ),
          ),
        ),
      ),
    );

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();

    expect(find.text('Invalid email'), findsOneWidget);

    controller.dispose();
  });

  testWidgets('toggles obscure text for password fields', (tester) async {
    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryTextField(
            hintText: 'Password',
            obscureText: true,
            controller: controller,
          ),
        ),
      ),
    );

    final editableText = tester.widget<EditableText>(find.byType(EditableText));
    expect(editableText.obscureText, isTrue);
    expect(find.byIcon(CupertinoIcons.eye_slash), findsOneWidget);

    await tester.tap(find.byIcon(CupertinoIcons.eye_slash));
    await tester.pump();

    final visibleText = tester.widget<EditableText>(find.byType(EditableText));
    expect(visibleText.obscureText, isFalse);
    expect(find.byIcon(CupertinoIcons.eye), findsOneWidget);

    controller.dispose();
  });

  testWidgets('does not show password toggle for regular fields', (
    tester,
  ) async {
    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryTextField(
            hintText: 'Email',
            obscureText: false,
            controller: controller,
          ),
        ),
      ),
    );

    expect(find.byIcon(CupertinoIcons.eye), findsNothing);
    expect(find.byIcon(CupertinoIcons.eye_slash), findsNothing);

    controller.dispose();
  });
}
