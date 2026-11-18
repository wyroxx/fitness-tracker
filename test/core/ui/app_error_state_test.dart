import 'package:fitness_tracker/core/ui/app_error_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('calls retry callback', (tester) async {
    tester.view.physicalSize = const Size(1000, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    var retries = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppErrorState(
            title: 'Error loading trainings',
            onRetry: () => retries++,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Retry'));

    expect(retries, 1);
    expect(find.text('Error loading trainings'), findsOneWidget);
  });
}
