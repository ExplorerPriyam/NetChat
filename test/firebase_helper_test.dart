import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/models/FirebaseHelper.dart';
import 'package:chatapp/models/UserModel.dart';

void main() {
  test('getUserModelbyId returns cached user without network call', () async {
    // 1. Setup dummy data
    final String uid = 'test_uid_123';
    final UserModel dummyUser = UserModel(
      uid: uid,
      fullname: 'Test User',
      email: 'test@example.com',
    );

    // 2. Inject into cache
    FirebaseHelper.injectCacheForTesting(uid, dummyUser);

    // 3. Call method
    // If cache logic is broken, this would try to call FirebaseFirestore.instance
    // and likely fail because we haven't mocked the platform channel or instance.
    final result = await FirebaseHelper.getUserModelbyId(uid);

    // 4. Verify
    expect(result, isNotNull);
    expect(result!.uid, equals(uid));
    expect(result.fullname, equals('Test User'));
  });

  test('invalidateCache removes user from cache', () async {
      final String uid = 'test_uid_456';
      final UserModel dummyUser = UserModel(uid: uid, fullname: 'Delete Me');

      FirebaseHelper.injectCacheForTesting(uid, dummyUser);

      // Verify it's there (indirectly, we know inject works from previous test)

      FirebaseHelper.invalidateCache(uid);

      // Now calling getUserModelbyId(uid) should trigger network call and fail (in this test env).
      bool networkCallTriggered = false;
      try {
        await FirebaseHelper.getUserModelbyId(uid);
      } catch (e) {
        // We expect an error because we don't have a real Firestore or mocks set up
        networkCallTriggered = true;
      }

      expect(networkCallTriggered, isTrue, reason: "Should trigger network call (and fail) after cache invalidation");
  });
}
