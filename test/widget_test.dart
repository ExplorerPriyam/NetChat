import 'package:chatapp/screens/Login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // We wrap Login in a MaterialApp because it uses Scaffold/Theme/MediaQuery.
    await tester.pumpWidget(const MaterialApp(home: Login()));

    // Verify that our title is present.
    expect(find.text('Net Chat'), findsOneWidget);

    // Verify that Email and Password fields are present
    expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);

    // Verify that Login button text is present (initially not loading)
    expect(find.text('Login'), findsOneWidget);

    // Verify that Sign Up button is present
    expect(find.text('Sign Up'), findsOneWidget);
  });
}
