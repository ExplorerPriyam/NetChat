import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/models/FirebaseHelper.dart';
import 'package:chatapp/models/UserModel.dart';

void main() {
  group('FirebaseHelper', () {
    test('getUserModelbyId returns cached user if available', () async {
      final testUid = 'test-uid-123';
      final testUser = UserModel(
        uid: testUid,
        fullname: 'Test User',
        email: 'test@example.com',
      );

      // Inject into cache
      FirebaseHelper.injectCacheForTesting(testUid, testUser);

      // Fetch user - should return from cache without calling Firestore
      final result = await FirebaseHelper.getUserModelbyId(testUid);

      expect(result, isNotNull);
      expect(result?.uid, testUid);
      expect(result?.fullname, 'Test User');
    });

    test('invalidateCache removes user from cache', () async {
      final testUid = 'test-uid-invalidate';
      final testUser = UserModel(
        uid: testUid,
        fullname: 'Test User',
      );

      // Inject into cache
      FirebaseHelper.injectCacheForTesting(testUid, testUser);

      // Verify it is in cache (by fetching it successfully without Firestore)
      var result = await FirebaseHelper.getUserModelbyId(testUid);
      expect(result, isNotNull);

      // Invalidate
      FirebaseHelper.invalidateCache(testUid);

      // Now fetch again. Since it's removed, it should try to call Firestore.
      // Since Firestore is not initialized/mocked, it should throw/error.
      // This confirms the cache MISS.
      expect(
        () async => await FirebaseHelper.getUserModelbyId(testUid),
        throwsA(anything),
        reason: 'Should attempt to call Firestore (and fail) after cache invalidation'
      );
    });
  });
}
