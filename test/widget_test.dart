import 'package:flutter_test/flutter_test.dart';

import 'package:chatapp/main.dart';

void main() {
  testWidgets('Splashscreen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Myapp());

    // Verify that the splash screen shows "Net Chat".
    expect(find.text('Net Chat'), findsOneWidget);

    // Pump to drain the timer (4 seconds in Splashscreen)
    await tester.pump(const Duration(seconds: 5));
  });
}
