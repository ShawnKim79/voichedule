import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:voichedule/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('full schedule flow', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    // Tap the microphone button
    await tester.tap(find.byIcon(Icons.mic));
    await tester.pumpAndSettle();

    // Expect to see a confirmation
    expect(find.text('Schedule created'), findsOneWidget);
  });
}
