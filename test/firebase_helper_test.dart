import 'package:chatapp/models/FirebaseHelper.dart';
import 'package:chatapp/models/UserModel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('FirebaseHelper.getUserModelbyId returns cached user and avoids Firestore call', () async {
    // 1. Create a dummy user
    final dummyUser = UserModel(
      uid: '123',
      fullname: 'Test User',
      email: 'test@example.com',
      profilepic: 'http://example.com/pic.jpg',
      phoneno: '1234567890',
    );

    // 2. Inject into cache
    FirebaseHelper.injectCacheForTesting({'123': dummyUser});

    // 3. Call the method
    // If cache is working, this returns immediately.
    // If cache is broken, this attempts to call FirebaseFirestore.instance, which
    // should fail in this test environment because Firebase isn't initialized.
    final result = await FirebaseHelper.getUserModelbyId('123');

    // 4. Verify
    expect(result, isNotNull);
    expect(result!.uid, equals('123'));
    expect(result.fullname, equals('Test User'));
  });
}
