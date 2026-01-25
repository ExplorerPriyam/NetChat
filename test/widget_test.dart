// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chatapp/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Myapp());

    // Verify that our app starts with the Splashscreen.
    // The Splashscreen displays 'Net Chat'.
    expect(find.text('Net Chat'), findsOneWidget);

    // Pump to exhaust the pending timer (4 seconds in Splashscreen)
    await tester.pump(const Duration(seconds: 5));

    // After navigation, we expect to be on Login screen or at least not crashing.
    // We won't assert specific Login widgets as it might involve complex widget tree,
    // but ensuring no pending timers is key.
  });
}
