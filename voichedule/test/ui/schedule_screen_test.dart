import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voichedule/ui/screens/schedule_screen.dart'; // This import will fail

void main() {
  testWidgets('ScheduleScreen has a microphone button', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MaterialApp(home: ScheduleScreen()));

    // Verify that our screen has a microphone button.
    expect(find.byType(ScheduleScreen), findsOneWidget);
    expect(find.byIcon(Icons.mic), findsOneWidget);
  });
}
