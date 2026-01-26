import 'package:flutter_test/flutter_test.dart';

import 'package:chatapp/main.dart';

void main() {
  testWidgets('App starts smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Myapp());

    // Verify that our app starts and shows Net Chat.
    expect(find.text('Net Chat'), findsOneWidget);

    // Fast forward time to handle the pending Timer in Splashscreen.
    // Splashscreen uses a 4-second timer to navigate.
    await tester.pump(const Duration(seconds: 5));
  });
}
