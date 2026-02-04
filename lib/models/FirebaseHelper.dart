import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static final Map<String, UserModel> _userCache = {};
  static const int _maxCacheSize = 100;

  /// Fetch function wrapper to allow mocking in tests.
  /// Defaults to [_fetchUserFromFirestore].
  static Future<UserModel?> Function(String uid) fetchUserFunction =
      _fetchUserFromFirestore;

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // 1. Check cache
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    // 2. Fetch data using the (possibly mocked) function
    UserModel? userModel = await fetchUserFunction(uid);

    // 3. Update cache if data found
    if (userModel != null) {
      if (_userCache.length >= _maxCacheSize) {
        _userCache.clear();
      }
      _userCache[uid] = userModel;
    }

    return userModel;
  }

  static Future<UserModel?> _fetchUserFromFirestore(String uid) async {
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      return UserModel.fromMap(docSnap.data() as Map<String, dynamic>);
    }
    return null;
  }
}
