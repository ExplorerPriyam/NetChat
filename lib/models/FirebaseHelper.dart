import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to store UserModel by uid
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

      // Store in cache
      if (userModel != null) {
        // Simple cache eviction policy
        if (_userCache.length >= 100) {
          _userCache.clear();
        }
        _userCache[uid] = userModel;
      }

      return userModel;
    }
    return null; // Ensure we return null if no data found
  }

  // Method to invalidate cache for a specific user
  static void clearCache(String uid) {
    _userCache.remove(uid);
  }
}
