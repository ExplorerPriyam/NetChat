import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to prevent N+1 queries in list views
  static final Map<String, UserModel> _userCache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Return cached user if available
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Add to cache
      if (userModel != null) {
        _userCache[uid] = userModel;

        // Simple eviction policy: prevent unbounded growth
        if (_userCache.length > 100) {
          _userCache.clear();
        }
      }

      return userModel;
    }
    return null;
  }

  // Method to invalidate cache when a user is updated
  static void clearCache(String uid) {
    _userCache.remove(uid);
  }
}
