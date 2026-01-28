import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to prevent N+1 queries in lists
  static final Map<String, UserModel> _userCache = {};
  // Max cache size to prevent memory issues
  static const int _maxCacheSize = 100;

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // 1. Check cache first
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    // 2. Fetch from network
    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // 3. Update cache
      if (_userCache.length >= _maxCacheSize) {
        // Simple eviction: remove the first key (oldest inserted)
        _userCache.remove(_userCache.keys.first);
      }
      _userCache[uid] = userModel;

      return userModel;
    }

    return null;
  }

  /// Invalidate cache for a specific user (e.g. on profile update)
  static void invalidateCache(String uid) {
    _userCache.remove(uid);
  }

  // For testing purposes only
  static void injectCacheForTesting(String uid, UserModel user) {
    _userCache[uid] = user;
  }
}
