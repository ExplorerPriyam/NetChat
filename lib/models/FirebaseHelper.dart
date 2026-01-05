import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to prevent redundant Firestore reads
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
      _userCache[uid] = userModel;
      return userModel;
    }
    return null;
  }

  /// Clears the cache for a specific user.
  /// Call this when a user's profile is updated.
  static void clearCache(String uid) {
    _userCache.remove(uid);
  }
}
