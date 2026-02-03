import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/screens/Login.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: Login()));

    // Verify that title is present
    expect(find.text('Net Chat'), findsOneWidget);

    // Verify that text fields are present (Email, Password)
    expect(find.byType(TextField), findsNWidgets(2));

    // Verify that login button is present
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });
}
