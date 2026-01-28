import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/models/FirebaseHelper.dart';
import 'package:chatapp/models/UserModel.dart';

void main() {
  test('FirebaseHelper returns cached user without network call', () async {
    final testUser = UserModel(
      uid: 'test_uid',
      fullname: 'Test User',
      email: 'test@example.com',
    );

    // Inject into cache
    FirebaseHelper.injectCacheForTesting('test_uid', testUser);

    // Retrieve
    // If cache logic is broken, this will try to call FirebaseFirestore.instance and fail/crash
    final result = await FirebaseHelper.getUserModelbyId('test_uid');

    // Verify
    expect(result, isNotNull);
    expect(result!.uid, 'test_uid');
    expect(result.fullname, 'Test User');
  });

  test('invalidateCache removes user from cache', () async {
     final testUser = UserModel(uid: 'test_uid_2');
     FirebaseHelper.injectCacheForTesting('test_uid_2', testUser);

     // Verify it's there
     var result = await FirebaseHelper.getUserModelbyId('test_uid_2');
     expect(result, isNotNull);

     // Invalidate
     FirebaseHelper.invalidateCache('test_uid_2');

     // Try to retrieve again - this should fail if it tries to hit network (because no mock)
     bool hitNetwork = false;
     try {
       await FirebaseHelper.getUserModelbyId('test_uid_2');
     } catch (e) {
       // Expecting an error because Firebase is not initialized/mocked
       // This confirms it went past the cache check
       hitNetwork = true;
     }

     expect(hitNetwork, true, reason: "Should have attempted network call after cache invalidation");
  });
}
