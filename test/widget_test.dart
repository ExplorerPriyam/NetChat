import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chatapp/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Myapp());

    // Verify that the splash screen shows 'Net Chat'.
    expect(find.text('Net Chat'), findsOneWidget);

    // Trigger the timer to navigate to Login
    await tester.pump(const Duration(seconds: 5));

    // Verify we are still seeing Net Chat (Login screen also has it)
    expect(find.text('Net Chat'), findsOneWidget);
  });
}
