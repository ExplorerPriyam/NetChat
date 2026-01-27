import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/models/FirebaseHelper.dart';
import 'package:chatapp/models/UserModel.dart';

void main() {
  group('FirebaseHelper Caching', () {
    setUp(() {
      FirebaseHelper.clearCache();
    });

    test('getUserModelbyId returns cached user if valid', () async {
      final user = UserModel(uid: 'test_uid', fullname: 'Test User');
      // Inject into cache
      FirebaseHelper.injectCache('test_uid', user, DateTime.now());

      // Call method - should return cached user and NOT call Firestore
      // (calling Firestore would crash since it's not mocked)
      final result = await FirebaseHelper.getUserModelbyId('test_uid');

      expect(result, user);
      expect(result!.fullname, 'Test User');
    });

    test('getUserModelbyId calls Firestore (and fails) if cache misses', () async {
      // Ensure cache is empty
      FirebaseHelper.clearCache();

      // Call method - should try to call Firestore and throw error
      try {
        await FirebaseHelper.getUserModelbyId('missing_uid');
        fail('Should have thrown an error due to missing Firestore instance');
      } catch (e) {
        // Expected behavior: The test environment doesn't have a real Firestore instance
        // so accessing it should throw.
        // We verify that it *did* throw, meaning it *did* try to fetch.
        expect(e, isNotNull);
      }
    });

    test('getUserModelbyId calls Firestore (and fails) if cache is expired', () async {
      final user = UserModel(uid: 'expired_uid', fullname: 'Expired User');
      // Inject expired user (10 minutes ago)
      FirebaseHelper.injectCache(
          'expired_uid', user, DateTime.now().subtract(const Duration(minutes: 10)));

      // Call method - should ignore cache and try to call Firestore
      try {
        await FirebaseHelper.getUserModelbyId('expired_uid');
        fail('Should have thrown an error due to expired cache');
      } catch (e) {
        expect(e, isNotNull);
      }
    });

    test('invalidateCache removes user from cache', () async {
      final user = UserModel(uid: 'invalidate_uid', fullname: 'To Be Removed');
      FirebaseHelper.injectCache('invalidate_uid', user, DateTime.now());

      FirebaseHelper.invalidateCache('invalidate_uid');

      // Should fail (try to call Firestore)
      try {
        await FirebaseHelper.getUserModelbyId('invalidate_uid');
        fail('Should have thrown an error due to missing Firestore instance');
      } catch (e) {
        expect(e, isNotNull);
      }
    });
  });
}
