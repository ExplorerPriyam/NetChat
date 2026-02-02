import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/screens/Login.dart';

void main() {
  testWidgets('Login screen has correct UX properties', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: Login(),
    ));

    // Verify that our title is present.
    expect(find.text('Net Chat'), findsOneWidget);

    // Find TextFields
    final emailFieldFinder = find.widgetWithText(TextField, 'Email');
    final passwordFieldFinder = find.widgetWithText(TextField, 'Password');

    expect(emailFieldFinder, findsOneWidget);
    expect(passwordFieldFinder, findsOneWidget);

    // Verify Email TextField properties
    final TextField emailTextField = tester.widget(emailFieldFinder);
    expect(emailTextField.keyboardType, TextInputType.emailAddress);
    expect(emailTextField.textInputAction, TextInputAction.next);

    // Verify Password TextField properties
    final TextField passwordTextField = tester.widget(passwordFieldFinder);
    expect(passwordTextField.obscureText, isTrue);
    expect(passwordTextField.textInputAction, TextInputAction.done);
    expect(passwordTextField.onSubmitted, isNotNull);

    // Verify Login Button exists
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });
}
