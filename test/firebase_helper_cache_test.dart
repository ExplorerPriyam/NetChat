import 'package:flutter_test/flutter_test.dart';
import 'package:chatapp/models/FirebaseHelper.dart';
import 'package:chatapp/models/UserModel.dart';

void main() {
  test('FirebaseHelper.getUserModelbyId caches the user model', () async {
    // Arrange
    const testUid = 'test_uid_123';
    final testUser = UserModel(
      uid: testUid,
      fullname: 'Test User',
      email: 'test@example.com',
    );

    int fetchCallCount = 0;

    // Mock the fetch function
    Future<UserModel?> mockFetch(String uid) async {
      fetchCallCount++;
      if (uid == testUid) {
        return testUser;
      }
      return null;
    }

    // Inject the mock
    FirebaseHelper.fetchUserFunction = mockFetch;

    // Act
    // First call - should trigger fetch
    final result1 = await FirebaseHelper.getUserModelbyId(testUid);

    // Second call - should use cache
    final result2 = await FirebaseHelper.getUserModelbyId(testUid);

    // Assert
    expect(result1, isNotNull);
    expect(result1!.uid, testUid);
    expect(result1.fullname, 'Test User');

    expect(result2, isNotNull);
    expect(result2!.uid, testUid);

    // Verify fetch was called only once
    expect(fetchCallCount, 1);
  });
}
