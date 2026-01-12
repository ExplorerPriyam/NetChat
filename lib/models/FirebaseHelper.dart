import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to reduce Firestore reads
  static final Map<String, UserModel> _userCache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache first
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Cache the result
      if (userModel != null) {
        // Simple size-based eviction policy
        if (_userCache.length >= 100) {
          _userCache.clear();
        }
        _userCache[uid] = userModel;
      }

      return userModel;
    }
    return null;
  }

  // Manually clear cache (useful after profile updates)
  static void clearCache() {
    _userCache.clear();
  }

  // Invalidate specific user in cache
  static void invalidateCache(String uid) {
    _userCache.remove(uid);
  }
}
