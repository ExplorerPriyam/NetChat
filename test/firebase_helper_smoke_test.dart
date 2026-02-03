import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/models/FirebaseHelper.dart';

void main() {
  test('FirebaseHelper has cache invalidation method', () {
    // This simply verifies that the method exists and can be called without error.
    // It does not test the Firestore interaction (which would require mocking).
    FirebaseHelper.invalidateCache();
  });
}
