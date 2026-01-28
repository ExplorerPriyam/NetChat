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
  testWidgets('Smoke test - App starts', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Myapp());

    // Wait for splash screen (it has a 4 second timer, but we just want to verify it renders)
    // We pump a few seconds to let animations settle if needed, but primarily we want to see the title.
    await tester.pump(const Duration(seconds: 5));

    // Verify that our app title shows up
    expect(find.text('Net Chat'), findsOneWidget);
  });
}
