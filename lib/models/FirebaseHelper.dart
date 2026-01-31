import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache
  static Map<String, UserModel> _cache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache first
    if (_cache.containsKey(uid)) {
      return _cache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Add to cache
      _cache[uid] = userModel;

      // Simple FIFO eviction if cache grows too large
      if (_cache.length > 100) {
        _cache.remove(_cache.keys.first);
      }

      return userModel;
    }
    return null;
  }

  // Invalidate specific cache entry (useful when profile updates)
  static void invalidateCache(String uid) {
    _cache.remove(uid);
  }

  // Helper for testing
  static void injectCacheForTesting(Map<String, UserModel> cache) {
    _cache = cache;
  }
}
