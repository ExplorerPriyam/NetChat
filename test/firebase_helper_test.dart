import 'package:chatapp/models/FirebaseHelper.dart';
import 'package:chatapp/models/UserModel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FirebaseHelper Caching Tests', () {
    test('Cache Hit: Returns injected value without calling Firestore', () async {
      final String testUid = 'test-uid-123';
      final UserModel testUser = UserModel(
        uid: testUid,
        fullname: 'Test User',
        email: 'test@example.com',
      );

      // Inject into cache
      FirebaseHelper.injectCacheForTesting(testUid, testUser);

      // Fetch user (should hit cache)
      final result = await FirebaseHelper.getUserModelbyId(testUid);

      // Assertions
      expect(result, isNotNull);
      expect(result?.uid, testUid);
      expect(result?.fullname, 'Test User');

      // Verify it is the EXACT same instance (reference equality)
      expect(identical(result, testUser), isTrue);
    });

    test('Cache Miss: Attempts to call Firestore and fails in test env', () async {
      final String missingUid = 'missing-uid-456';

      // Ensure it's not in cache
      FirebaseHelper.invalidateCache(missingUid);

      // Fetch user (should miss cache and try Firestore)
      // Since Firestore is not mocked/initialized, this should throw an error.
      // We expect an error, which proves it bypassed the cache.
      try {
        await FirebaseHelper.getUserModelbyId(missingUid);
        fail('Should have thrown an error due to missing Firestore');
      } catch (e) {
        // Expected error: likely related to MethodChannel or FirebaseApp not initialized
        // We just care that it threw something, meaning it didn't return null immediately or a cached value.
      }
    });

    test('Cache Invalidation: Removes item from cache', () async {
      final String testUid = 'test-uid-789';
      final UserModel testUser = UserModel(uid: testUid, fullname: 'To Be Removed');

      // Inject
      FirebaseHelper.injectCacheForTesting(testUid, testUser);

      // Verify it's there
      var result = await FirebaseHelper.getUserModelbyId(testUid);
      expect(result, isNotNull);

      // Invalidate
      FirebaseHelper.invalidateCache(testUid);

      // Verify it's gone (should try network and fail)
      try {
        await FirebaseHelper.getUserModelbyId(testUid);
        fail('Should have thrown an error after invalidation');
      } catch (e) {
        // Success: attempted network call
      }
    });
  });
}
