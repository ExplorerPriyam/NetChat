import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Static cache to store user models
  static final Map<String, UserModel> _userCache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check if the user is already in the cache
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);
      // Update cache
      _userCache[uid] = userModel;
      return userModel;
    }
    return null;
  }

  // Clear specific user from cache (e.g. after profile update)
  static void clearCache(String uid) {
    _userCache.remove(uid);
  }

  // Clear all cache
  static void clearAllCache() {
    _userCache.clear();
  }
}
