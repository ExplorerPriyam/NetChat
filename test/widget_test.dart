import 'package:chatapp/screens/Login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Login screen has title and button', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Wrap Login in MaterialApp because it uses Scaffold and potentially Navigator
    await tester.pumpWidget(const MaterialApp(home: Login()));

    // Verify that the title "Net Chat" is present.
    expect(find.text('Net Chat'), findsOneWidget);

    // Verify that the "Login" button is present.
    expect(find.text('Login'), findsOneWidget);
  });
}
