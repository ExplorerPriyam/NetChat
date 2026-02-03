import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // ⚡ Bolt Optimization: In-memory cache to prevent N+1 Firestore reads
  // The cache stores up to 100 user profiles.
  static final Map<String, UserModel> _userCache = {};
  static const int MAX_CACHE_SIZE = 100;

  /// Clears the user cache manually.
  static void invalidateCache() {
    _userCache.clear();
  }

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

      // Store in cache with simple eviction policy
      if (_userCache.length >= MAX_CACHE_SIZE) {
        _userCache.clear();
      }
      _userCache[uid] = userModel;

      return userModel;
    }

    return null;
  }
}
