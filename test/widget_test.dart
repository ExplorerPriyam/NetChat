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
  testWidgets('Net Chat smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Myapp());

    // Wait for the splash screen timer to finish.
    // The splash screen has a 4 second timer.
    await tester.pump(const Duration(seconds: 5));
    // Pump again to ensure the navigation transition completes
    await tester.pumpAndSettle();

    // Verify that the 'Net Chat' title appears on the login screen.
    expect(find.text('Net Chat'), findsOneWidget);

    // Verify that we are on the login screen (e.g. looking for email field or login button)
    expect(find.text('Login'), findsOneWidget);
  });
}
