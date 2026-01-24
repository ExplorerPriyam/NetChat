import 'package:flutter_test/flutter_test.dart';

import 'package:chatapp/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Myapp());

    // Verify that "Net Chat" text is present.
    expect(find.text('Net Chat'), findsOneWidget);

    // Flush the timer
    await tester.pump(const Duration(seconds: 5));
  });
}
