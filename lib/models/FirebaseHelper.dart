import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to store fetched UserModels
  // This prevents redundant Firestore reads, especially in lists like Homepage
  static final Map<String, UserModel> _userCache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache first to avoid network call
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);
      // Cache the result for future use
      _userCache[uid] = userModel;
      return userModel;
    }
    return null;
  }

  // Method to remove a specific user from the cache
  // Should be called when a user's profile is updated
  static void clearCache(String uid) {
    _userCache.remove(uid);
  }

  // Method to clear the entire cache
  // Useful on logout or app reset
  static void clearAllCache() {
    _userCache.clear();
  }
}
