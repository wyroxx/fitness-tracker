import 'package:fitness_tracker/app/theme/app_theme.dart';
import 'package:fitness_tracker/features/trainings/data/models/workout_session.dart';
import 'package:fitness_tracker/features/trainings/presentation/widgets/workout_session_widget.dart';
import 'package:fitness_tracker/features/workout_editor/presentation/widgets/sets_dialog.dart';
import 'package:fitness_tracker/features/workout_editor/presentation/widgets/workout_session_card.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('validates optional weight and reps against the API limits', () {
    final controllers = SetControllers();
    addTearDown(controllers.dispose);

    expect(controllers.toWorkoutSet(), isNull);
    controllers.reps.text = '8';
    expect(controllers.toWorkoutSet()!.weight, isNull);

    for (final input in ['62.5', '62,5']) {
      controllers.weight.text = input;
      expect(controllers.validationError, isNull);
      expect(controllers.toWorkoutSet()!.weight, 62.5);
    }

    for (final input in ['0', '500']) {
      controllers.weight.text = input;
      expect(controllers.validationError, isNull);
    }

    for (final input in ['.', '62.5.1', '-1', '500.1', 'NaN', 'Infinity']) {
      controllers.weight.text = input;
      expect(controllers.validationError, isNotNull);
      expect(controllers.toWorkoutSet, throwsFormatException);
    }

    controllers.weight.text = '62.5';
    for (final input in ['-1', '8.5', '101']) {
      controllers.reps.text = input;
      expect(controllers.validationError, isNotNull);
      expect(controllers.toWorkoutSet, throwsFormatException);
    }
    controllers.reps.text = '100';
    expect(controllers.toWorkoutSet()!.reps, 100);
  });

  testWidgets('renders fractional and whole weights in both set summaries', (
    tester,
  ) async {
    final session = WorkoutSession.fromJson({
      'id': 7,
      'name': 'Bench Press',
      'sets': [
        {'set_number': 1, 'reps': 8, 'weight': 62.5},
        {'set_number': 2, 'reps': 10, 'weight': 60},
      ],
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              WorkoutSessionWidget(
                session: session,
                index: 1,
                isExpanded: true,
                onPressed: () {},
              ),
              WorkoutSessionSummaryCard(session: session),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Set 1: 62.5kg x 8'), findsNWidgets(2));
    expect(find.text('Set 2: 60kg x 10'), findsNWidgets(2));
  });

  testWidgets('saves decimal weights entered with either separator', (
    tester,
  ) async {
    WorkoutSession? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                saved = await showSetsDialog(context, 'Bench Press', 7);
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '62.5');
    await tester.enterText(fields.at(1), '8');
    await tester.enterText(fields.at(2), '62,5');
    await tester.enterText(fields.at(3), '10');

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.sets.map((set) => set.weight), [62.5, 62.5]);
    expect(saved!.sets.map((set) => set.reps), [8, 10]);
  });

  testWidgets('keeps Save accessible with six sets, keyboard and error', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 720);
    addTearDown(tester.view.reset);
    await (FontLoader(
      'Inter',
    )..addFont(rootBundle.load('assets/fonts/InterVariable.ttf'))).load();
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const Scaffold()),
    );
    final result = showSetsDialog(
      tester.element(find.byType(Scaffold)),
      'Bench Press',
      7,
    );
    await tester.pumpAndSettle();
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('Add set'));
      await tester.pumpAndSettle();
    }

    final lastWeight = find.byType(TextField).at(10);
    await tester.enterText(lastWeight, '501');
    tester.view.viewInsets = const FakeViewPadding(bottom: 310);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.textContaining('Set 6: Weight must').hitTestable(),
      findsOneWidget,
    );
    expect(find.text('Save').hitTestable(), findsOneWidget);
    await tester.ensureVisible(lastWeight);
    await tester.pumpAndSettle();
    expect(lastWeight.hitTestable(), findsOneWidget);
    await tester.enterText(lastWeight, '62.5');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect((await result)!.sets.single.weight, 62.5);
  });

  testWidgets('keeps malformed input or outside-limit values from saving', (
    tester,
  ) async {
    WorkoutSession? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                saved = await showSetsDialog(context, 'Bench Press', 7);
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '62.5');
    await tester.enterText(fields.at(0), '62.5.1');
    expect(tester.widget<TextField>(fields.at(0)).controller!.text, '62.5');
    await tester.enterText(fields.at(1), '8');
    await tester.enterText(fields.at(1), '8.5');
    expect(tester.widget<TextField>(fields.at(1)).controller!.text, '8');

    await tester.enterText(fields.at(0), '501');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(saved, isNull);
    expect(
      find.text('Set 1: Weight must be between 0 and 500 kg'),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNWidgets(4));

    await tester.enterText(fields.at(0), '62.5');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(saved!.sets.single.weight, 62.5);
  });
}
